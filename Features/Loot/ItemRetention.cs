using System;
using System.Collections.Generic;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Clock;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.World;
using StoneshardMP.Net;

// The save-state script whose per-chunk load the exemption rides: the loader hands it each kind's saved
// entities (tag -> list) with the tags a respawn flag is wiping this load ("drop" among them, flag 16).
[assembly: HookScript(nameof(Scripts.scr_locationRoomEntityDynamicLoad))]

namespace StoneshardMP.Features.Loot;

// How long a player's things stay on the ground: the "Player item retention" rule (the host's, ServerSettings).
// The game wipes a place's dropped loot ("drop"-tagged entities, flag 16) whenever the place respawns it - its
// respawn timers, a dungeon reset, the caravan moving on - so gear dropped where someone died could be gone when
// they walked back. This spares a player's own drops that wipe, and - if the rule is n turns, not -1 - gives each
// one a deletion turn of its own: n after it was dropped, marked on the item and cleared when its turn comes.
// The drop turn itself is marked too ("DropTurn"), so a later change of the rule puts the new length on things
// already lying there - counted from the same drop, as the length was when they fell - and a place entered after
// the change takes the new length at its load the same way.
//
// The mark rides the item's own data ("Drop", its drop turn and "DeleteTurn" as absolute turn counts), so it
// travels wherever the item does: into a place's save (the game clones the data map into its saved state), across LootSync (the
// saved state is what's sent), back out of a container. What carries it between places is the game's own
// per-chunk machinery, and the work stays per chunk too:
// - A place's load (one look per chunk, everything awake then) is where items are spared the wipe - moved from
//   the "drop" tag to "mpKeep" in the loaded state, a tag no respawn flag excludes - and where saved timers are
//   taken up again (one past due: gone at once, it expired while the place was away).
// - While playing, only the running of the place (AreaOwnership: the owner, or whoever's alone there) keeps the
//   watch - a small table of item -> turn, no reading of culled items on the way - and clears what's due as each
//   world turn passes. LootSync tells the others, as it does any loot that left.
// A drop is marked where it's made (so the mark reaches the owner's world in the drop's saved state), by the same
// signals LootSync reads for a drop of ours - the action log's "dropped" line, our arrows and butchering, our
// throws - plus the game's forced drop (a death, a wound, a full bag), which never reaches that log.
public sealed class ItemRetention
{
    // (A drop window after each of those signals, as LootSync's; at most this far from our player, an arrow's
    // landing or a butchered corpse for the thing that appeared there to be ours.)
    private const long WindowMs = 1500;
    private const double DropReach = 80;

    // The tag player items wear in a place's loaded state while a respawn is wiping "drop"; the tag they go back
    // to on a load that isn't wiping (so the game's own "drop" behaviour - food rotting on the ground - keeps on).
    private const string DropTag = "drop";
    private const string KeepTag = "mpKeep";

    // The mod's marks on an item's data: it's a player's (spared the wipe), the turn it fell (or last came back
    // to the ground), and the turn it goes at (absolute counts of the game's turns, as GameClock.Turns counts
    // them). The fall turn is what a changed rule counts its new length from.
    private const string MarkKey = "Drop";
    private const string DropKey = "DropTurn";
    private const string TurnKey = "DeleteTurn";

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly Func<bool> _inSharedWorld;
    private readonly Func<int> _retention;
    // What we run (never a follower's game): the player items on the ground here, by the turn each goes at.
    private readonly Dictionary<Instance, int> _watch = new();
    // Where our arrows just dropped their ammo, and where we just butchered, and until when either counts.
    private readonly List<(double X, double Y, long Until)> _shots = new();
    private long _windowUntil;
    private int _turns = -1;
    // The rule as last applied here: a change of it, seen at the tick, is put on what's already lying here
    // (RestampGround) in the same step - as StatusLength moves its word at its tick.
    private int _appliedRetention;
    private bool _hasAppliedRetention;

    public ItemRetention(ModContext context, Session session, AreaOwnership ownership, Func<bool> inSharedWorld,
        Func<int> retention)
    {
        _context = context;
        _session = session;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        _retention = retention;

        // (The same signals LootSync reads for a drop of ours - the log line, the arrow, the butchering - plus
        // the inventory items' drop itself (user event 15: Other_25 - Other_15 is user event 5, equipping,
        // which is not a drop), which is how a death, a wound and a full bag drop things unheard.)
        Scripts.scr_actionsLogItem.Before(context, call =>
        {
            if (call.Args.Length > 0 && call.Args[0].AsString == "playerDropItems")
                OpenWindow();
            return false;
        });
        foreach (string drop in new[] { "gml_Object_o_inv_slot_Other_25", "gml_Object_o_inv_weapon_slot_Other_25", "gml_Object_o_inv_consum_Other_25" })
            context.OnCode(drop, before: (_, _) =>
            {
                OpenWindow();
                return false;
            });
        // One of our arrows landing (its user event 1 drops its ammo by its target with scr_loot_drop).
        context.OnCode("gml_Object_o_arrow_Other_11", before: (self, _) =>
        {
            if (self.Exists && Units.IsPlayer(self.Get("owner")))
                _shots.Add((self.Get("target_x").AsReal, self.Get("target_y").AsReal, Environment.TickCount64 + WindowMs));
            return false;
        });
        // One of our arrows hitting a unit (its user event 0): the ammo the hit leaves on the ground there - a sling
        // stone its roll spared, an arrow a shield knocked down - drops by the struck unit: ours to retain all the same.
        context.OnCode("gml_Object_o_arrow_Other_10", before: (self, _) =>
        {
            if (self.Exists && Units.IsPlayer(self.Get("owner")))
                _shots.Add((self.Get("x").AsReal, self.Get("y").AsReal, Environment.TickCount64 + WindowMs));
            return false;
        });
        // Our player butchering a corpse (its meat, hides and extra loot, made by the corpse with scr_loot).
        context.OnCode("gml_Object_o_flaying_Other_10", before: (self, _) =>
        {
            if (self.Exists && Units.IsPlayer(self.Get("owner"))
                && Instance.Of(self.Get("target")) is { IsNone: false } corpse && corpse.Exists)
                _shots.Add((corpse.Get("x").AsReal, corpse.Get("y").AsReal, Environment.TickCount64 + WindowMs));
            return false;
        });

        // Anything new on the ground: a drop of ours gets its mark (and the watch, if we run this place); anything
        // already marked - a copy made from another game's saved state, or a player thing spilled back out of a
        // container - is stamped afresh, its drop turn with it: a timer runs while a thing lies on the ground,
        // not while it's carried.
        GroundItems.OnAdded(context, OnItemAdded);

        // A place's loaded state: spare the player things the wipe is about to make, or hand the spared ones back
        // their "drop" tag on a load that isn't wiping.
        Scripts.scr_locationRoomEntityDynamicLoad.Before(context, call =>
        {
            OnSavedStateLoad(call);
            return false;
        });

        // The place's loot has just loaded (all of it awake): the chunk's one look - the watch taken up again,
        // and what the saved timers say expired while we were away, gone before it's seen.
        context.OnCode("gml_Object_o_roomEntityLoader_Other_16", after: (_, _) => TakeUpWatch());

        _ownership.Changed += (_, _) =>
        {
            if (!_inSharedWorld())
                return;
            if (_ownership.Role == AreaRole.Follower)
                _watch.Clear();
            else
                Rescan();
        };
    }

    public void Clear()
    {
        _watch.Clear();
        _shots.Clear();
        _windowUntil = 0;
        _turns = -1;
        _hasAppliedRetention = false;
    }

    // The watch made again from what's on the ground (everything awake then, as at a place's load): after our
    // role here changed, or the dev tools put the place back. What the timers say expired goes at once.
    public void Rescan()
    {
        _watch.Clear();
        TakeUpWatch();
    }

    // Each frame: the world turn count is what the timers go by - one look over the watch as it moves on.
    public void Tick()
    {
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || Rooms.IsChanging)
        {
            if (_watch.Count > 0 || _turns >= 0)
                Clear();
            return;
        }
        if (_shots.Count > 0)
            _shots.RemoveAll(shot => shot.Until <= Environment.TickCount64);
        int turns = GameClock.Turns();
        if (turns < 0)
            return;
        // (A change of the rule - ours edited, or the host's word put in ours - goes on what's lying here
        // first, counted from each thing's drop; only then does the turn's clearing run, on the new turns
        // of the things (RestampGround). Turns don't move while the settings stand open, so a rule being
        // typed settles here long before anything it shortens can be cleared by it.)
        int retention = _retention();
        if (!_hasAppliedRetention)
        {
            _appliedRetention = retention;
            _hasAppliedRetention = true;
        }
        else if (retention != _appliedRetention)
        {
            int previous = _appliedRetention;
            _appliedRetention = retention;
            RestampGround(previous, retention, turns);
        }
        if (turns == _turns)
            return;
        _turns = turns;
        ClearDue(turns);
    }

    // ---- what's ours to mark ----

    private void OpenWindow() => _windowUntil = Environment.TickCount64 + WindowMs;

    private void OnItemAdded(GroundItem item)
    {
        if (!_inSharedWorld() || Rooms.IsChanging)
            return;
        Instance id = item.Instance;
        if (id.IsGone)
            return;
        ModData data = item.ModData(_context);
        bool ours = IsOurDrop(item);
        if (!ours && !data.Has(MarkKey))
            return;
        // (A follower's stamp travels to the place's owner in the drop's saved state; its copy there is made
        // from it, and stamped afresh on arrival by this same path.)
        data[MarkKey] = 1;
        StampTimer(data);
        if (_ownership.Role != AreaRole.Follower && data[TurnKey] is { IsUndefined: false } at)
            _watch[id.Persist()] = at.AsInt;
    }

    // Whether the thing that just appeared is ours: it came from one of our throws, or it landed by our player
    // while a drop of ours was just now, or by where our arrow landed or our knife butchered.
    private bool IsOurDrop(GroundItem item)
    {
        Instance id = item.Instance;
        foreach (Instance shell in Shells())
            if (Carrying(shell).Equals(id) && Units.IsPlayer(shell.Get("owner")))
                return true;
        long now = Environment.TickCount64;
        var near = new List<(double X, double Y)>(_shots.Count + 1);
        foreach (var (x, y, until) in _shots)
            if (until > now)
                near.Add((x, y));
        if (_windowUntil > now && OurPlayer.Instance is { IsNone: false } player)
            near.Add((player.Get("x").AsReal, player.Get("y").AsReal));
        foreach (var (x, y) in near)
            if (Math.Sqrt(Math.Pow(item.X - x, 2) + Math.Pow(item.Y - y, 2)) <= DropReach)
                return true;
        return false;
    }

    // The item's timer, set now: its drop turn is this one, and n turns from it the deletion turn - or the
    // deletion turn taken off (the rule is off - and never clears; the drop turn stays, so the rule turned
    // back on counts from the same drop).
    private void StampTimer(ModData data)
    {
        int retention = _retention();
        int turns = GameClock.Turns();
        if (turns < 0)
        {
            if (data.Has(TurnKey))
                data.Remove(TurnKey);
            if (data.Has(DropKey))
                data.Remove(DropKey);
            return;
        }
        data[DropKey] = turns;
        if (retention >= 0)
            data[TurnKey] = turns + retention;
        else if (data.Has(TurnKey))
            data.Remove(TurnKey);
    }

    // The length put on one marked thing's timer, counted from its drop: the drop turn it carries, or - a
    // thing marked before drop turns were carried - its old deletion turn less the length it was stamped
    // under (the previous rule, where known; at a load, the rule as it stands, which is that length unless
    // the rule changed while the place was away). A thing with neither (marked under "never clears", before
    // drop turns were carried) counts from now: when it fell isn't known. The drop turn is written back
    // either way, so the next change counts from it directly. Returns the deletion turn, or -1 when the
    // rule never clears.
    private int Restamp(ModData data, int turns, int retention, int? previous)
    {
        int stampedUnder = previous ?? retention;
        int drop = data.Has(DropKey) ? data[DropKey].AsInt
            : data.Has(TurnKey) && stampedUnder >= 0 ? data[TurnKey].AsInt - stampedUnder
            : turns;
        data[DropKey] = drop;
        if (retention < 0)
        {
            if (data.Has(TurnKey))
                data.Remove(TurnKey);
            return -1;
        }
        int at = drop + retention;
        data[TurnKey] = at;
        return at;
    }

    // The rule changed in play: the new length goes on the marked things already lying here, counted from
    // the drop turn each carries (Restamp) - a shorter one can put some past due, cleared as the next turn
    // comes (ClearDue, in this same tick when the turn has moved). A follower restamps nothing: the place's
    // owner runs the same change in its game and clears there, the loot going from its world as any loot
    // that left. What isn't awake isn't read either: its watch turn is moved by the change's difference,
    // and a thing the change first puts a timer on is taken up at the place's next load (its drop turn
    // travels in its data) or at its next landing on the ground here.
    private void RestampGround(int previous, int retention, int turns)
    {
        if (_ownership.Role == AreaRole.Follower || !Gm.InGame)
            return;
        var seen = new HashSet<Instance>();
        int restamped = 0;
        foreach (GroundItem item in GroundItems.All(includeCulled: false))
        {
            Instance id = item.Instance;
            if (id.IsGone)
                continue;
            ModData data = item.ModData(_context);
            if (!data.Has(MarkKey))
                continue;
            seen.Add(id.Persist());
            int at = Restamp(data, turns, retention, previous);
            restamped++;
            if (retention < 0)
                _watch.Remove(id.Persist());
            else
                _watch[id.Persist()] = at;
        }
        foreach (Instance id in new List<Instance>(_watch.Keys))
        {
            if (id.IsGone)
            {
                _watch.Remove(id);
                continue;
            }
            if (seen.Contains(id))
                continue;
            // (Off screen, the watch is all that's touched: moved by the same difference, counted too, as
            // it goes at the new turn all the same. Under a rule that was off no watch entry stands to move.)
            if (retention < 0)
            {
                _watch.Remove(id);
                restamped++;
            }
            else if (previous >= 0)
            {
                _watch[id] = _watch[id] + (retention - previous);
                restamped++;
            }
        }
        if (restamped > 0)
            _context.Log($"Player item retention: re-applied {(retention < 0 ? "never clears" : $"{retention} turns")} to {restamped} dropped item(s) already on the ground");
    }

    // ---- the watch: the world's turn against each item's ----

    private void ClearDue(int turns)
    {
        if (_ownership.Role == AreaRole.Follower || _watch.Count == 0)
            return;
        List<Instance>? due = null;
        foreach (var (item, at) in _watch)
            if (at <= turns)
                (due ??= new List<Instance>()).Add(item);
        if (due == null)
            return;
        HashSet<Instance>? carried = null;
        int cleared = 0;
        var names = new List<string>();
        foreach (Instance item in due)
        {
            if (item.IsGone)
            {
                _watch.Remove(item);
                continue;
            }
            // (Never one still in the air: the throw reads it when it lands - it goes then.)
            carried ??= Carried();
            if (carried.Contains(item))
                continue;
            _watch.Remove(item);
            cleared++;
            if (names.Count < 5)
                names.Add(new GroundItem(item).ObjectName);
            item.Destroy();
        }
        if (cleared > 0)
            _context.Log($"Player item retention: cleared {cleared} item(s)"
                + (names.Count > 0 ? $": {string.Join(", ", names)}" + (cleared > names.Count ? ", ..." : "") : ""));
    }

    // One look over the place's ground items as it stands loaded: the marked ones on the watch at the rule as
    // it stands over each one's drop turn (Restamp - so a change made while the place was away is the length
    // its things go by here), one past due destroyed (it expired while the place was away), and with the rule
    // off the timers come off - the rule never clears.
    private void TakeUpWatch()
    {
        if (!_inSharedWorld() || _ownership.Role == AreaRole.Follower || !Gm.InGame)
            return;
        int turns = GameClock.Turns();
        if (turns < 0)
            return;
        int retention = _retention();
        HashSet<Instance>? carried = null;
        foreach (GroundItem item in GroundItems.All(includeCulled: false))
        {
            Instance id = item.Instance;
            if (id.IsGone)
                continue;
            ModData data = item.ModData(_context);
            if (!data.Has(MarkKey))
                continue;
            int at = Restamp(data, turns, retention, null);
            if (retention < 0)
            {
                _watch.Remove(id.Persist());
                continue;
            }
            if (at <= turns)
            {
                // (Expired while the place was away - gone at once, unless it's still in the air in a throw.)
                carried ??= Carried();
                if (carried.Contains(id))
                {
                    _watch[id.Persist()] = at;
                    continue;
                }
                id.Destroy();
                continue;
            }
            _watch[id.Persist()] = at;
        }
    }

    // ---- a place's saved state: the wipe, and the player things spared it ----

    // The loader hands the saved state of one kind (its tag -> list of saved things) with the tags a respawn flag
    // is wiping this load. Wiping "drop": the player things there move to "mpKeep" - a tag no flag excludes - and
    // load under it, so the wipe leaves them and the save keeps them there. Not wiping: the spared ones move back
    // to "drop" - the game's own dropped-loot behaviour (food rotting where it lies) keeps on as it was.
    private void OnSavedStateLoad(ScriptCall call)
    {
        if (!_inSharedWorld() || call.Args.Length < 4 || call.Args[1].AsDsMap is not { } tags)
            return;
        if (Excludes(call.Args[3], DropTag))
        {
            if (tags.GetList(DropTag) is not { } drops)
                return;
            int moved = MoveMarked(drops, tags, DropTag, KeepTag);
            if (moved > 0)
                _context.Log($"Item retention: spared {moved} player item(s) the place's loot respawn");
        }
        else if (tags.GetList(KeepTag) is { } kept)
            MoveMarked(kept, tags, KeepTag, DropTag);
    }

    // The marked entries of one tag's list, moved to another's (made when first needed): out of the list they're
    // in with the game's own ds_list_delete - that leaves the entry alive, its mark going with the slot - and
    // into the other, marked as the saved thing it is. (The mark sits in the entry's item data, under the key
    // ModData gives this mod's marks there.)
    private int MoveMarked(DsList from, DsMap tags, string fromTag, string toTag)
    {
        string markKey = _context.Id + ":" + MarkKey;
        int moved = 0;
        DsList to = default;
        bool hasTo = false;
        for (int i = from.Count - 1; i >= 0; i--)
        {
            if (from[i].AsDsMap is not { } entity || entity.GetMap("dataMap") is not { } data || !data.Has(markKey))
                continue;
            GmValue entry = from[i];
            Game.CallBuiltin("ds_list_delete", from.Id, i);
            if (!hasTo)
            {
                if (tags.GetList(toTag) is not { } found)
                {
                    found = DsList.Create();
                    tags.AddList(toTag, found);
                }
                to = found;
                hasTo = true;
            }
            to.Add(entry);
            Game.CallBuiltin("ds_list_mark_as_map", to.Id, to.Count - 1);
            moved++;
        }
        if (moved > 0 && from.Count == 0)
            tags.Remove(fromTag);
        return moved;
    }

    // Whether the loader's excluded tags (a GML array) have this one.
    private static bool Excludes(GmValue array, string tag)
    {
        if (array.AsArray is not { } tags)
            return false;
        for (int i = 0; i < tags.Length; i++)
            if (tags[i].Kind == GmKind.String && tags[i].AsString == tag)
                return true;
        return false;
    }

    // ---- the dev tools' hand ----

    // "Clean drops" (the dev tools): every marked thing lying on this place's ground - a player's drop, whoever
    // dropped it, the mark riding its data from game to game - destroyed now, its watch entry taken out with it.
    // What the place was made with, or another creature left, is unmarked and stays. (Never one still turning in
    // the air - a hop onto its tile, or a throw's arc: the game reads it when it lands, and removing it there
    // crashed it; it goes with the next press once it lies still.) What leaves our world leaves the others' with
    // it, as any loot that left (LootSync): a follower's press is told to the owner as a pickup, the owner's its
    // diff. Returns how many went.
    public int ForceClean()
    {
        if (!Gm.InGame)
            return 0;
        HashSet<Instance>? carried = null;
        var cleared = new List<Instance>();
        var names = new List<string>();
        foreach (GroundItem item in GroundItems.All())
        {
            Instance id = item.Instance;
            if (id.IsGone)
                continue;
            // (The mark read first - cheap, and a marked thing is a player's drop, never one of the place's own
            // static ones: IsStatic, which wakes a culled one to read it, is asked only of the marked.)
            if (!item.ModData(_context).Has(MarkKey) || item.IsStatic || item.InFlight)
                continue;
            carried ??= Carried();
            if (carried.Contains(id))
                continue;
            cleared.Add(id);
            if (names.Count < 5)
                names.Add(item.ObjectName);
        }
        if (cleared.Count == 0)
            return 0;
        foreach (Instance id in cleared)
        {
            _watch.Remove(id);
            id.Destroy();
        }
        _context.Log($"Dropped items cleaned: {cleared.Count} player-dropped item(s)"
            + (names.Count > 0 ? $": {string.Join(", ", names)}" + (cleared.Count > names.Count ? ", ..." : "") : ""));
        return cleared.Count;
    }

    // ---- the game's own helpers, as LootSync keeps them ----

    // The shells a throw flies by, each carrying its item as loot_object: o_throwed_loot - the throw skill's shell,
    // where a player's or an enemy's thrown item flies (the one the game's throws fly by) - and o_physical_shell,
    // the older shell, kept for whatever still flies one.
    private static IEnumerable<Instance> Shells()
    {
        foreach (Instance shell in Instances.All(GameObjectId.o_physical_shell))
            yield return shell;
        foreach (Instance shell in Instances.All(GameObjectId.o_throwed_loot))
            yield return shell;
    }

    // The items in the air in a throw.
    private static HashSet<Instance> Carried()
    {
        var carried = new HashSet<Instance>();
        foreach (Instance shell in Shells())
            if (Carrying(shell) is { IsNone: false } item)
                carried.Add(item);
        return carried;
    }

    // The item a throw carries (none if it carries none that's still there).
    private static Instance Carrying(Instance shell)
        => Instance.Of(shell.Get("loot_object")) is { IsNone: false, Exists: true } item ? item : default;

    // For the dev tools: the rule, and what the watch holds.
    public string DevSummary
    {
        get
        {
            int retention = _retention();
            int next = -1;
            foreach (int at in _watch.Values)
                if (next < 0 || at < next)
                    next = at;
            return $"retention {(retention < 0 ? "never clears" : $"{retention} turns")}, {_watch.Count} on the watch"
                + (next >= 0 ? $", next at turn {next} (now {Math.Max(_turns, 0)})" : "");
        }
    }
}
