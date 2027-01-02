using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json.Nodes;
using LiteNetLib;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.Summons;
using StoneshardMP.Features.World;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Areas;

// An area's units - NPCs, animals, enemies - are its owner's where players share a place (AreaOwnership: whoever got
// there first, not always the host): the owner knows its roster best, and a follower there makes its own match it.
// What travels is only what changed: the owner keeps what it last sent for each unit (OwnerScan), and - a follower
// catching up excepted - sends just the units changed or new and the ids of those gone (AreaUnitsDeltaPacket). A
// follower that has no roster to go on asks for the whole of it (UnitsResyncPacket), and gets the full roster
// (AreaUnitsPacket) once; from then on only the changes travel. Each of the owner's units a follower binds to its
// twin here or makes, kept as the owner has it (cell, health, state, animation, the effects and skill cooldowns on
// it), its own AI off, and anything the owner doesn't have removed. A unit our own game lets out on a copy (a
// hive's defenders, hatched, summoned by a death) the owner hasn't got is told to it (SpawnUnitPacket), which
// makes it there as the game makes its own - left alone it stood here only, fought by nobody else. A copy has no turns of its own to tick a
// cooldown down, so the icon over a skill would show the count it was made with, or one that never went down. What
// a follower's own actions do to its copies - a knockback, a stun - goes to the owner (CombatSync), which does it to
// the real ones: until the roster has caught up with it (Moved, EffectsChanged - a moment), the copy isn't put back
// as the roster has it.
// When we stop following - the owner's gone, and we run the place now - our copies are handed back: their AI on and
// their turns ours again (legacy: scr_mp_units_release). Left as they were, they'd stand frozen: no AI, out of our
// turns. Following a new owner, ours are bound to its units afresh (the same units, matched again by object and cell).
// (Legacy: scr_mp_area_unit_snapshot, scr_mp_area_unit_apply.)
public sealed class AreaUnits
{
    // The variables the game picks a unit's animation from: copied, not only the sprite it's showing.
    private static readonly string[] LookKeys =
    {
        "idle_spr", "default_sprite", "fight_sprite", "corpse_sprite", "head_sprite", "ko_sprite", "jailed_spr",
        "spr_sleep", "spr_work", "avatar", "fixed_sprite", "flying_sprite", "npc_sprite",
    };

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly Func<int> _playerObject;
    private readonly NpcFloorTransfers _transfers;
    private int _frame;
    // Whether a sprite is one of the game's own (the same id in every game) - a sprite made at run time isn't.
    private readonly Dictionary<int, bool> _assetSprites = new();
    // The caravan's camp - Verren, the quartermaster, the followers - isn't shared: every game makes the same camp from the
    // caravan's state, which is shared (CaravanSync), and runs its people itself. A copy of another game's camp was the
    // camp as it was built there: a follower just recruited by someone else - in their camp only once it's built again
    // - was removed from ours, and talking to Verren failed. Whether an object is one of them (read once).
    private static readonly GameObjectId[] CampPeople =
    {
        GameObjectId.o_npc_caravan_follower, GameObjectId.o_verren_brynn, GameObjectId.o_verren_cart,
        GameObjectId.o_verren_cart_prepare, GameObjectId.o_npc_quartermaster_brynn,
        // (The camp's horses and its delivery man, its training dummies - the camp's own, made by every game: a
        // follower took them away as units the owner doesn't have, and the camp stood half empty.)
        GameObjectId.o_horse_caravan, GameObjectId.o_npc_delivery, GameObjectId.o_dummy_parent,
    };
    // The coop's chickens are the village's chicken object: the camp's are told apart by the preset they came from.
    private const string CoopChickens = "Coop_Chickens";
    private readonly Dictionary<int, bool> _campPerson = new();
    // Owner: our units' sync ids (what they go by on the wire).
    private readonly Dictionary<Instance, long> _syncIds = new();
    private long _nextSyncId;
    // Follower: the owner's units bound to ours (by the owner's sync id), every unit of ours ever bound (an unbound twin is
    // looked for among the rest), and which we were sent in the latest roster.
    private readonly Dictionary<long, Instance> _bound = new();
    private readonly HashSet<Instance> _everBound = new();
    private readonly HashSet<Instance> _current = new();
    // Follower: our units whose AI was off of their own when we bound them (training dummies - o_dummy_parent - never
    // act): handed back, the game's turns would wake them (Units.ReturnToTurns switches AI on), and a camp's dummies
    // chased and hit the player (#43). Theirs is put back off.
    private readonly HashSet<Instance> _aiOff = new();
    // The place those are for: a new place starts them over (the units of the last one are gone).
    private string? _place;
    // Follower: what was last applied to each of our units (the owner's entry for it) - only what's changed since is
    // written, each write being a call into the game; each unit's object, read once; the size of the player's list of
    // units to run each turn, after ours were last taken out of it.
    private readonly Dictionary<Instance, JsonObject> _applied = new();
    private readonly Dictionary<Instance, int> _objectOf = new();
    private int _turnsSize = -1;
    // Follower: the roster being applied, a few units a frame (UnitsPerFrame) rather than all at once - one that comes
    // meanwhile waits for it to finish (the latest one), so a pass always gets to its end, where what the owner didn't
    // send is removed (a big place's roster takes longer than the owner takes to send the next: starting over each time,
    // that never happened, and a twin made beside one of ours left both); where it's got to, the units it's bound so far,
    // and whether any is new.
    private const int UnitsPerFrame = 12;
    private JsonObject[]? _roster, _waiting;
    private int _next;
    private readonly HashSet<Instance> _pass = new();
    private bool _passBound;
    // Follower: which of our units are big (more than one cell - read once), and the units not yet bound with their object
    // and cell, worked out once a pass when a unit needs its twin.
    private readonly Dictionary<Instance, bool> _poly = new();
    private Dictionary<(int Obj, Cell Cell), List<Instance>>? _unbound;
    // Follower: copies our own actions moved (the cell, and until when the roster may still have them where they were),
    // and put effects on (until when the roster may not have them yet).
    private const long CatchUpMs = 1500;
    private readonly Dictionary<Instance, (Cell Cell, long Until)> _movedByUs = new();
    private readonly Dictionary<Instance, long> _effectsByUs = new();
    // Follower: copies held off the owner's cell because a unit stands on it here (our player above all):
    // their entry is applied - recorded as the owner's - so no roster word for them follows when the cell
    // frees; retried here (RetryHeld) until it does.
    private readonly Dictionary<Instance, JsonObject> _held = new();
    // Follower: the units here at the last look - one made since (our own logic on a copy letting one out) isn't
    // the owner's, and is told to it (LocalSpawns) rather than standing here alone.
    private readonly HashSet<Instance> _localUnits = new();
    // Owner: units that stepped under their own power (scr_turn) since their entry was last built - carried as
    // "stepped" on the next entry, so a follower replays its attack of opportunity only for a unit's own step.
    // A displacement that took no step (a knockback, a pull, a teleport - scr_change_coordinat) provokes none,
    // as in the game itself, where the penalty attack is rolled from scr_turn alone. Spent as each entry is built.
    private readonly HashSet<Instance> _stepped = new();
    // Owner: what was last sent for each unit (its roster entry). Only what's changed since goes out again - the
    // every-few-frames cost of a roster (each read a call into the game, each entry a tree of nodes) was paid for
    // the whole place whether it had moved or not, and in a town full of townsfolk it had mostly not.
    private readonly Dictionary<Instance, JsonObject> _sentUnits = new();
    // Owner: the followers a full roster goes to - a new one in the place, or one that asked (UnitsResyncPacket);
    // the rest get the changes alone.
    private readonly HashSet<int> _needsFull = new();
    // Owner: the followers the last scan sent to, so one come or gone is seen (and everyone catches up afresh).
    private List<int> _followers = new();
    // Owner: scratch of a scan - the units seen, the entries changed, the ids gone.
    private readonly HashSet<Instance> _seen = new();
    private readonly List<JsonObject> _changed = new();
    private readonly List<long> _removedIds = new();
    private readonly List<(Instance Unit, JsonObject Entry)> _gone = new();
    // Follower: whether a full roster's pass is done for the bindings we have now. The changes only go on a roster:
    // till one is behind them - we started following, our bindings were forgotten, the place changed - they're
    // dropped, and the owner is asked for the whole of it.
    private bool _hasFull;
    // Follower: changes that came while a roster's pass was still being applied, taken after it in their order.
    private readonly List<(JsonObject[] Entries, long[] Removed)> _pendingDeltas = new();
    // Follower: whether the pass being applied is a roster's changes (the owner's gone units named, not looked for).
    private bool _passIsDelta;
    private long[]? _passRemoved;

    public AreaUnits(ModContext context, Session session, AreaOwnership ownership, Func<int> playerObject,
        Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _ownership = ownership;
        _playerObject = playerObject;
        _transfers = new NpcFloorTransfers(context, ownership, inSharedWorld);
        session.On<AreaUnitsPacket>(Receive);
        session.On<AreaUnitsDeltaPacket>(ReceiveDelta);
        session.On<UnitsResyncPacket>(ReceiveResync);
        session.On<SpawnUnitPacket>(ReceiveSpawn);
        ownership.Changed += RoleChanged;
        // A room's end, before the game tears its instances down: the units we stream - ours (the owner's) and the
        // copies (a follower's) - removed quietly, their Destroy events skipped. The destruction's cascade ran the
        // enemy bookkeeping (a torch's toggle, the skill sets it changes) over skill instances the same destruction
        // had already taken, and the game died reading one (a client leaving a building's floors, the torch-bearing
        // dark ones among them). The place is saved by now: what's here is what the save keeps.
        Rooms.OnLeaving(context, _ =>
        {
            if (!Gm.InGame)
                return;
            int playerObject = _playerObject();
            int removed = 0;
            var names = new List<string>();
            foreach (Instance unit in Instances.All(GameObjectId.o_enemy))
            {
                int obj = unit.Get("object_index").AsInt;
                // (Another player's stand-in, or a player's summon: its caster's game runs it.)
                if (obj == playerObject || SummonSync.IsPlayers(unit) || IsCampPerson(unit))
                    continue;
                if (removed < 8)
                    names.Add(Gm.ObjectGetName(obj));
                removed++;
                // The controller can end the room before the NPC's own Room End runs.
                _transfers.BeforeRemoval(unit);
                // (Taken out as the owner's gone units are - RemoveUnit, not Units.Remove alone: its Explore window
                // shut with it (CloseExplore: the window's Destroy, which the room's end runs when it tears the
                // window down, re-evaluates every skill icon still open (its `with (o_skill_ico) event_user(15)`),
                // and one of the copies' icons would read the skill maps this quiet removal takes - the unit's
                // CleanUp is where they die), and its effects and passive skills taken without their Destroy events.
                // Units.Remove runs the effects' events itself, after the skills - the room's end is no death: a
                // torch-bearing dark one's o_db_dark puts its torch away there, changing its skill sets over ids the
                // same removal had taken - "Variable set failed is_open - read only variable?", on entering a new
                // area.)
                RemoveUnit(unit);
            }
            // (The floor's people taken out: what the save keeps comes back as the floor is built again. When one
            // is found missing or amiss after, this says what left and how much.)
            if (removed > 0)
                _context.Log($"A floor's end: {removed} unit(s) here removed quietly ({string.Join(", ", names)}{(removed > 8 ? ", ..." : "")})");
        });
        // The ancient troll is three cells wide ([x][center][x]: placelist [0,0], [-1,0], [1,0]) and its shockwave's
        // area is laid from the middle one: cast to the left or right, it starts on the troll's own side cell. The
        // cast makes its tiles where the area's zones are (o_shockwave_birth's user event 0), so they're moved out first.
        context.OnCode("gml_Object_o_shockwave_birth_Other_10", before: (self, _) =>
        {
            StartShockwavePastBody(self);
            return false;
        });
        // A big unit is in every cell of its footprint from the moment it's made - the game fills the position grid
        // for it on a move only, and the ancient troll stands where it spawned until it walks (its side cells read
        // empty otherwise: clicks there find nothing, and its skill areas are drawn a cell short on each side).
        context.OnCode("gml_Object_o_ancientTroll_Create_0", after: (self, _) => PolyCells.Occupy(self));
        // Its death clears the collision grid's cells but not the position grid's - only the cells x, xx and
        // xprevious: the footprint we filled would be left naming a destroyed instance.
        context.OnCode("gml_Object_o_ancientTroll_Destroy_0", before: (self, _) =>
        {
            if (!self.IsNone && self.Exists)
                Game.CallScript("scr_enemy_poly_cell_posgrid_clear", self, self.Get("grid_x").AsInt, self.Get("grid_y").AsInt);
            return false;
        });
    }

    // A sideways shockwave of the ancient troll's starts two cells from its middle - [here][x][c][x][here] - with its
    // whole area moved out together, so it reaches as many cells as before. One up, down or diagonal stays as it is, as
    // does one that already starts clear of the body.
    private static void StartShockwavePastBody(Instance birth)
    {
        if (birth.IsNone || !birth.Exists || Instance.Of(birth.Get("owner")) is not { IsNone: false } caster
            || !caster.Exists || caster.Get("object_index").AsInt != (int)GameObjectId.o_ancientTroll)
            return;
        Instance troll = caster.Persist();
        Cell center = Units.CellOf(troll);
        var zones = new List<(Instance Zone, Cell Offset)>();
        foreach (Instance zone in Instances.All(GameObjectId.o_skill_aoe_zone))
            if (zone.Exists && Instance.Of(zone.Get("main_owner")) is { IsNone: false } owner && owner.Persist().Equals(troll))
                zones.Add((zone, Cell.At(zone.Get("x").AsReal, zone.Get("y").AsReal) - center));
        if (zones.Count == 0)
            return;
        // (Sideways: every zone on one side of the middle, and as many rows above the troll's as below.)
        int side = Math.Sign(zones[0].Offset.X);
        if (side == 0 || zones.Any(z => Math.Sign(z.Offset.X) != side) || zones.Sum(z => z.Offset.Y) != 0)
            return;
        int shift = 2 - zones.Min(z => Math.Abs(z.Offset.X));
        if (shift <= 0)
            return;
        foreach (var (zone, _) in zones)
        {
            Instance moved = zone;
            moved["x"] = zone.Get("x").AsReal + side * shift * Cell.Size;
        }
    }

    public void Clear()
    {
        _frame = 0;
        _place = null;
        _syncIds.Clear();
        _bound.Clear();
        _everBound.Clear();
        _current.Clear();
        _aiOff.Clear();
        _applied.Clear();
        _objectOf.Clear();
        _turnsSize = -1;
        _roster = null;
        _waiting = null;
        _pass.Clear();
        _poly.Clear();
        _unbound = null;
        _movedByUs.Clear();
        _effectsByUs.Clear();
        _held.Clear();
        _stepped.Clear();
        _sentUnits.Clear();
        _needsFull.Clear();
        _followers.Clear();
        _localUnits.Clear();
        _seen.Clear();
        _changed.Clear();
        _removedIds.Clear();
        _gone.Clear();
        _hasFull = false;
        _pendingDeltas.Clear();
        _passIsDelta = false;
        _passRemoved = null;
    }

    /// <summary>Follower: whether the owner's roster is being applied to our copies (moved, set, their effects matched) -
    /// what that does to them isn't ours to send the owner.</summary>
    public bool Applying { get; private set; }

    /// <summary>Dev tools - owner: our units with their sync ids.</summary>
    public IEnumerable<(long Id, Instance Unit)> Synced => _syncIds.Select(p => (p.Value, p.Key)).ToList();

    /// <summary>Dev tools - follower: our copies, by the owner's sync id they're bound to.</summary>
    public IEnumerable<(long Id, Instance Unit)> Bound => _bound.Select(p => (p.Key, p.Value)).ToList();

    /// <summary>Dev tools: a line on where it's got to.</summary>
    public string DevSummary => $"synced {_syncIds.Count}, bound {_bound.Count}, in roster {_current.Count}, ever bound {_everBound.Count}"
        + (_roster != null ? $", applying {_next}/{_roster.Length}" : "") + (_waiting != null ? ", one waiting" : "")
        + $", moved by us {_movedByUs.Count}, effects by us {_effectsByUs.Count}"
        + $", sent {_sentUnits.Count}, needs full {_needsFull.Count}, full {_hasFull}, queued deltas {_pendingDeltas.Count}";

    /// <summary>Follower: our own action moved one of our copies of the owner's units to this cell (the owner's been told):
    /// it isn't put back where the roster has it until the roster's caught up, or a moment's passed.</summary>
    public void Moved(Instance unit, Cell cell) => _movedByUs[unit.Persist()] = (cell, Environment.TickCount64 + CatchUpMs);

    /// <summary>Follower: our own action put an effect on one of our copies (the owner's been told): its effects aren't
    /// matched to the roster's for a moment, while the owner's catch up.</summary>
    public void EffectsChanged(Instance unit) => _effectsByUs[unit.Persist()] = Environment.TickCount64 + CatchUpMs;

    /// <summary>Owner: a unit stepped under its own power (scr_turn, where the game rolls its penalty attack) - its
    /// next roster entry carries the step, and a follower replays its attack of opportunity for that move alone.</summary>
    public void Stepped(Instance unit)
    {
        unit = unit.Persist();
        if (_ownership.Role == AreaRole.Owner && _syncIds.ContainsKey(unit))
            _stepped.Add(unit);
    }

    /// <summary>Whether this unit is one of the owner's, from the latest roster (for the debug dump).</summary>
    public bool IsOwners(Instance unit) => _current.Contains(unit.Persist());

    /// <summary>Follower: the owner's sync id for one of our units bound to one of its; null if it isn't one.</summary>
    public long? OwnerIdOf(Instance unit)
    {
        unit = unit.Persist();
        foreach (var (hostId, bound) in _bound)
            if (bound.Persist().Equals(unit))
                return hostId;
        return null;
    }

    /// <summary>Follower: our unit bound to the owner's with this sync id; none if there's none.</summary>
    public Instance LocalOf(long hostId)
        => _bound.TryGetValue(hostId, out Instance unit) && unit.Exists ? unit : default;

    /// <summary>Owner: the sync id one of our units goes by (what a follower calls it); null if it hasn't one yet.</summary>
    public long? SyncIdOf(Instance unit)
    {
        unit = unit.Persist();
        foreach (var (synced, id) in _syncIds)
            if (synced.Persist().Equals(unit))
                return id;
        return null;
    }

    /// <summary>Owner: our unit going by this sync id (what a follower calls it); none if there's none here now.</summary>
    public Instance UnitOf(long syncId)
    {
        foreach (var (unit, id) in _syncIds)
            if (id == syncId)
                return unit.Exists ? unit : default;
        return default;
    }

    public void Tick()
    {
        _frame++;
        _transfers.Tick();
        // (Following: the roster we're applying, a few more units of it - or the one that came meanwhile, from its start.)
        if (_roster == null && _waiting != null)
            StartPass(_waiting, delta: false, removed: null);
        if (_roster != null && _ownership.Role == AreaRole.Follower)
            Profiler.Measure(_context, "area units applied", ApplySome);
        if (_ownership.Role == AreaRole.Follower && _session.Connected && Gm.InGame && _frame % AskEvery == 0
            && !_hasFull && _roster == null && _waiting == null)
            // (No roster to go on, and none coming that we know of: asked once, our ask may have met the owner
            // before it knew it runs this place, or our place's word may have been stale when its roster came.
            // The owner sends only changes now - without the ask again, we'd wait for ever.)
            AskForRoster();
        if (_ownership.Role == AreaRole.Follower && _session.Connected && Gm.InGame && _frame % 6 == 0)
            LocalSpawns();
        if (_ownership.Role == AreaRole.Follower && Gm.InGame && _frame % 6 == 0 && _roster == null && _waiting == null)
            RetryHeld();
        if (!_session.Connected || !Gm.InGame || _ownership.Role != AreaRole.Owner || _ownership.Place is not { } place
            || _frame % 6 != 0)
            return;
        NewPlace(place);
        OwnerTick(place);
    }

    // (A follower's ask for the roster again, every so often while it has none.)
    private const int AskEvery = 60;

    private void Receive(RemotePlayer sender, AreaUnitsPacket packet)
    {
        if (_ownership.Role != AreaRole.Follower || sender.Slot != _ownership.Owner || packet.Place != _ownership.Place)
            return;
        if (OurPlayer.State()?.Place != packet.Place)
            return;
        NewPlace(packet.Place, ask: false);
        // (A full roster has everything: changes queued behind the pass being applied are in it.)
        _pendingDeltas.Clear();
        // (Taken in the next frames, from its start - once the one being applied is done: the latest one waits.)
        _waiting = ParseRoster(packet.Snapshot);
        if (_roster == null)
            StartPass(_waiting, delta: false, removed: null);
    }

    private void ReceiveDelta(RemotePlayer sender, AreaUnitsDeltaPacket packet)
    {
        if (_ownership.Role != AreaRole.Follower || sender.Slot != _ownership.Owner || packet.Place != _ownership.Place)
            return;
        if (OurPlayer.State()?.Place != packet.Place)
            return;
        NewPlace(packet.Place, ask: false);
        if (packet.Removed.Length == 0 && packet.ChangedJson.Length == 0)
            return;
        JsonObject[] entries = ParseRoster(packet.ChangedJson);
        if (entries.Length == 0 && packet.Removed.Length == 0)
            return;
        // (A pass is being applied - or its roster waits to start: the changes go after it, in their order. A change
        // come while a roster waits was sent after that roster - the wire keeps the order - and has what the roster
        // doesn't: dropped, a one-word change - a death most of all, said but once - would be lost for good.)
        if (_roster != null || _waiting != null)
        {
            _pendingDeltas.Add((entries, packet.Removed));
            return;
        }
        // (No roster behind the changes - the one asked for has them; till it's applied, they're dropped.)
        if (!_hasFull)
            return;
        StartPass(entries, delta: true, removed: packet.Removed);
    }

    private void ReceiveResync(RemotePlayer sender, UnitsResyncPacket packet)
    {
        if (_ownership.Role != AreaRole.Owner || packet.Place != _ownership.Place)
            return;
        _needsFull.Add(sender.Slot);
    }

    // Follower: a unit our own game let out since the last look - a copy's passive skill (a hive's defenders),
    // an egg hatching, a death's making - that the owner hasn't got: told to the owner, which makes it there
    // as the game makes its own (ReceiveSpawn); its roster then binds ours to it, and it stands in every game
    // as one unit. Only once a full roster is in (till then what stands here is the room's own making, twin to
    // the owner's, not a spawn to tell of), and never a copy (bound, or ever bound), a summon or a camp person.
    private void LocalSpawns()
    {
        var current = Instances.All(GameObjectId.o_enemy).Select(u => u.Persist()).ToHashSet();
        var fresh = current.Where(u => !_localUnits.Contains(u)).ToList();
        _localUnits.Clear();
        _localUnits.UnionWith(current);
        if (!_hasFull || _roster != null || _waiting != null || _ownership.Place is not { } place
            || OurPlayer.State()?.Place != place)
            return;
        int playerObject = _playerObject();
        int sent = 0;
        foreach (Instance unit in fresh)
        {
            if (!unit.Exists || _bound.Values.Contains(unit) || _everBound.Contains(unit))
                continue;
            int obj = ObjectOf(unit);
            if (obj == playerObject || SummonSync.IsOurs(unit) || SummonSync.IsPlayers(unit) || IsCampPerson(unit))
                continue;
            var cell = Units.CellOf(unit);
            _session.Send(new SpawnUnitPacket(place, Gm.ObjectGetName(obj), cell.X, cell.Y), _ownership.Owner);
            sent++;
        }
        if (sent > 0)
            _context.Log($"Units here our game let out alone: {sent} told to the place's owner to make");
    }

    // Owner: a follower's game let a unit out alone - made here as the game makes its own, at the cell it told:
    // the roster sends it as any unit of ours, and the follower's binds to it there. Already here (the place's
    // own logic reached it first): left, its roster binds the follower's twin.
    private void ReceiveSpawn(RemotePlayer sender, SpawnUnitPacket packet)
    {
        if (_ownership.Role != AreaRole.Owner || packet.Place != _ownership.Place || !_ownership.Others.Contains(sender.Slot)
            || !Gm.InstanceExists(GameObjectId.o_player) || Rooms.IsChanging)
            return;
        int obj = Gm.AssetGetIndex(packet.Object);
        if (obj < 0 || !Game.CallBuiltin("object_exists", obj).AsBool
            || (obj != (int)GameObjectId.o_enemy && !Gm.ObjectIsAncestor(obj, (int)GameObjectId.o_enemy)))
            return;
        var cell = new Cell(packet.CellX, packet.CellY);
        if (Instances.All(GameObjectId.o_enemy).Any(u => ObjectOf(u) == obj && Units.CellOf(u) == cell))
            return;
        Instance made = Instance.Of(Game.CallScript("scr_enemy_create", default, cell.X * 26 + 13.0, cell.Y * 26 + 13.0, obj, true, true));
        if (!made.IsNone && made.Exists)
        {
            // (scr_enemy_create puts it in the position grid only: its cell blocked for a unit here too
            // (UnitGrids), or the other game - and this one's own units - walk onto it.)
            UnitGrids.Register(made);
            _context.Log($"A unit made as another game had it: {packet.Object} at {cell.X},{cell.Y} - its roster will bind theirs to it");
        }
    }

    // Follower: the owner is asked for its whole roster. The changes only go on a roster - without one behind
    // them, a follower has nothing to apply them to.
    private void AskForRoster()
    {
        if (!_session.Connected || _ownership.Role != AreaRole.Follower
            || _ownership.Place is not { } place || _ownership.Owner < 0)
            return;
        _session.Send(new UnitsResyncPacket(place), _ownership.Owner);
    }

    // The entries a roster or a change names: a JSON array of the owner's per-unit entries (an empty one for none).
    private static JsonObject[] ParseRoster(string json)
        => json.Length > 0 && JsonNode.Parse(json) is JsonArray roster
            ? roster.OfType<JsonObject>().ToArray()
            : Array.Empty<JsonObject>();

    private void StartPass(JsonObject[] roster, bool delta, long[]? removed)
    {
        _roster = roster;
        _waiting = null;
        _next = 0;
        _pass.Clear();
        _passBound = false;
        _unbound = null;
        _passIsDelta = delta;
        _passRemoved = removed;
    }

    // Our role in the place changed. No longer following (alone, or the owner now): our copies are ours to run again.
    // Following someone else now: ours are bound to their units afresh. Owning now: our units get ids of their own.
    private void RoleChanged(AreaRole was, int wasOwner)
    {
        AreaRole now = _ownership.Role;
        if (was == AreaRole.Follower && now != AreaRole.Follower)
            Release();
        else if (now == AreaRole.Follower && _ownership.Owner != wasOwner)
            ForgetBindings();
        if (now == AreaRole.Owner && was != AreaRole.Owner)
        {
            _syncIds.Clear();
            _stepped.Clear();
        }
        if (now == AreaRole.Follower)
            AskForRoster();
    }

    // Our copies of the owner's units handed back: their AI on, their turns ours again - the units are the same, only
    // who runs them has changed - and what we kept of the owner's roster forgotten.
    private void Release()
    {
        var copies = _bound.Values.Concat(_everBound).Where(unit => unit.Exists).Distinct().ToList();
        foreach (Instance copy in copies)
            RoomDefaults(copy);
        if (Gm.InGame && copies.Count > 0 && Units.ReturnToTurns(copies))
            _context.Log($"No longer following here: {copies.Count} unit(s) ours to run again");
        foreach (Instance still in _aiOff)
            if (still.Exists)
                still["ai_is_on"] = false;
        ForgetBindings();
    }

    // The owner's units we'd bound and applied forgotten (our units stay: matched again by object and cell).
    private void ForgetBindings()
    {
        _bound.Clear();
        _everBound.Clear();
        _current.Clear();
        _aiOff.Clear();
        _applied.Clear();
        _turnsSize = -1;
        _roster = null;
        _waiting = null;
        _pass.Clear();
        _unbound = null;
        _movedByUs.Clear();
        _effectsByUs.Clear();
        _held.Clear();
        _localUnits.Clear();
        _stepped.Clear();
        _hasFull = false;
        _pendingDeltas.Clear();
        _passIsDelta = false;
        _passRemoved = null;
    }

    private void NewPlace(string place, bool ask = true)
    {
        if (place == _place)
            return;
        _place = place;
        _syncIds.Clear();
        _bound.Clear();
        _everBound.Clear();
        _current.Clear();
        _aiOff.Clear();
        _applied.Clear();
        _objectOf.Clear();
        _turnsSize = -1;
        _roster = null;
        _waiting = null;
        _pass.Clear();
        _poly.Clear();
        _unbound = null;
        _movedByUs.Clear();
        _effectsByUs.Clear();
        _held.Clear();
        _localUnits.Clear();
        _stepped.Clear();
        _sentUnits.Clear();
        _needsFull.Clear();
        _followers.Clear();
        _removedIds.Clear();
        _hasFull = false;
        _pendingDeltas.Clear();
        _passIsDelta = false;
        _passRemoved = null;
        // (A new place, and we follow its owner: our bindings are of the last place - its whole roster is asked
        // for. Not when the ask comes by packet: the owner is already sending us its state.)
        if (ask && _ownership.Role == AreaRole.Follower)
            AskForRoster();
    }

    // Owner: what to tell the followers now. Every unit in the room read as its roster entry and held against what
    // went out last: only the entries changed - a unit moved, hurt, changed its pose - and the units gone go out,
    // the whole roster to a follower catching up alone. A town's folk mostly stand where they stood: most scans
    // find nothing to send, where once the whole place went out every few frames whatever it was doing.
    private void OwnerTick(string place)
    {
        List<int> followers = _ownership.Others.ToList();
        if (followers.Count == 0)
        {
            // (No one here to run the place for: what was sent is forgotten, and the next follower starts over.)
            _sentUnits.Clear();
            _stepped.Clear();
            _needsFull.Clear();
            _followers.Clear();
            return;
        }
        // (A follower come or gone: everyone's roster is made sure of, the whole of it to each.)
        bool followersChanged = followers.Count != _followers.Count || followers.Except(_followers).Any();
        _followers = followers;
        if (followersChanged)
            foreach (int follower in followers)
                _needsFull.Add(follower);
        _needsFull.RemoveWhere(slot => !followers.Contains(slot));
        OwnerScan(place, followers);
    }

    private void OwnerScan(string place, List<int> followers)
    {
        int playerObject = _playerObject();
        Dictionary<Instance, JsonObject>? indicators = null;
        _changed.Clear();
        _removedIds.Clear();
        _seen.Clear();
        foreach (Instance unit in Instances.All(GameObjectId.o_enemy))
        {
            int obj = unit.Get("object_index").AsInt;
            // (Another player's stand-in, or a player's summon: its caster's game runs it - SummonSync.)
            if (obj == playerObject || SummonSync.IsPlayers(unit) || IsCampPerson(unit))
                continue;
            _seen.Add(unit);
            JsonObject entry = EntryOf(unit, obj, indicators ??= Indicators());
            if (_sentUnits.TryGetValue(unit, out JsonObject? was) && SameAsSent(was, entry))
                continue;                 // (as it was sent: the entry sent stands)
            _sentUnits[unit] = entry;
            _changed.Add(entry);
        }
        // (Units the scan no longer finds - a death, a floor's end - are said gone: the follower takes its copy of
        // each away.)
        foreach (var (unit, entry) in _sentUnits)
            if (!_seen.Contains(unit))
                _gone.Add((unit, entry));
        foreach (var (unit, entry) in _gone)
        {
            _sentUnits.Remove(unit);
            _stepped.Remove(unit.Persist());
            if (entry["id"]?.GetValue<long>() is { } id)
                _removedIds.Add(id);
            // (The BlackTablet ritual's NPCs leaving the roster is said with their name: the priest
            // flickering in and out of the circle is the followers' copies going with it - what took
            // him out of this game is traced in BlackTabletRitualGuard.)
            if (entry["obj"]?.GetValue<int>() is int obj && Gm.ObjectGetName(obj) is string name
                && (name.StartsWith("o_npc_priest", StringComparison.Ordinal) || name.StartsWith("o_npc_undertaker", StringComparison.Ordinal)))
                _context.Log($"Roster: {name} is no longer among our enemies here - the followers take their copies of it away");
        }
        _gone.Clear();
        if (_changed.Count == 0 && _removedIds.Count == 0 && _needsFull.Count == 0)
            return;
        // (A complete roster - or a change - is often larger than LiteNetLib's 1,020-byte sequenced-packet cap.
        // ReliableOrdered fragments it safely and also keeps each follower's rosters in order: a follower never
        // applies a change before the roster or change its owner sent before it.)
        string changed = _changed.Count > 0 ? ChangedJson() : "[]";
        long[] removed = _removedIds.ToArray();
        foreach (int follower in followers)
        {
            if (_needsFull.Remove(follower))
                _session.Send(new AreaUnitsPacket(place, FullJson()), follower, DeliveryMethod.ReliableOrdered);
            else if (changed.Length > 2 || removed.Length > 0)
                _session.Send(new AreaUnitsDeltaPacket(place, changed, removed), follower, DeliveryMethod.ReliableOrdered);
        }
    }

    // Owner: whether an entry read now is what went out last. The frame of a sprite's animation is left out of it:
    // a working, walking town's folk change it many times a second, and it says nothing that lasts - the copies run
    // their own animation at the speed the entry carries, and every change that does last - a step, a wound, a state -
    // brings the frame along with it. Counted in, an at-ease town would never once read as unchanged and the changes
    // would be a roster again (every few frames, the thing this was to stop). The one-shot "stepped" mark is left
    // out with the frame: it's spent on the entry built for the step that set it, and counted in, that entry's
    // successor - same cell, mark gone - would go out as a change of its own.
    private static bool SameAsSent(JsonObject was, JsonObject now)
    {
        foreach (var (key, value) in was)
        {
            if (key == "frame" || key == "stepped")
                continue;
            if (!JsonNode.DeepEquals(value, now[key]))
                return false;
        }
        return true;
    }

    // Owner: one real unit in the room - NPC, animal, enemy; not another player's - as its roster entry.
    private JsonObject EntryOf(Instance unit, int obj, Dictionary<Instance, JsonObject> indicators)
    {
        var look = new JsonObject();
        foreach (string key in LookKeys)
            // (A sprite made at run time has an id of this game's alone: not copied.)
            if (unit.Get(key) is { Kind: GmKind.Real } value && (value.AsReal < 0 || IsAssetSprite(value.AsInt)))
                look[key] = value.AsReal;
        var (x, y) = Units.CellOf(unit);
        if (!_syncIds.TryGetValue(unit, out long syncId))
            _syncIds[unit] = syncId = ++_nextSyncId;
        // (Its own step since the last entry, if any - spent here: this entry is the move it describes, and a
        // follower replays its attack of opportunity only for a move so marked.)
        bool stepped = _stepped.Remove(unit.Persist());
        return new JsonObject
        {
            ["id"] = syncId, ["obj"] = obj, ["x"] = x, ["y"] = y, ["stepped"] = stepped, ["hp"] = unit.Get("HP").ToJsonNode(),
            ["state"] = unit.Get("state").AsString, ["sleeping"] = unit.Get("is_sleeping").ToJsonNode(),
            ["neutral"] = unit.Get("is_neutral").ToJsonNode(), ["playerEnemy"] = unit.Get("is_player_enemy").ToJsonNode(), ["flip"] = unit.Get("image_xscale").AsReal < 0,
            // (Whether a move of it provokes an attack of opportunity - the ancient troll's doesn't: false - kept as
            // the owner has it, so a copy never rolls one it shouldn't.)
            ["penaltyAttack"] = unit.Get("havePenaltyAttack").AsBool,
            // (A big one's body: its object's cells, as the owner has them - the copy's own Create makes the same,
            // but the footprint the position grid and the skill areas go by must be the owner's.)
            ["poly"] = unit.Get("is_poly_cell").AsBool, ["placelist"] = unit.Get("placelist").ToJsonNode(),
            ["sprite"] = unit.Get("sprite_index").ToJsonNode(), ["frame"] = unit.Get("image_index").ToJsonNode(),
            ["speed"] = unit.Get("image_speed").ToJsonNode(), ["angle"] = unit.Get("image_angle").ToJsonNode(),
            ["alpha"] = unit.Get("image_alpha").ToJsonNode(), ["look"] = look,
            // (A town NPC out of sight - at home for the night, on another floor - is flattened and hidden; back, it's
            // shown again: scr_invis_enable_npc / scr_invis_disable_npc.)
            ["yscale"] = unit.Get("image_yscale").ToJsonNode(), ["hidden"] = unit.Get("isHidden").ToJsonNode(),
            ["npcName"] = unit.Get("name").ToJsonNode(), ["lifeAnimation"] = unit.Get("is_life").ToJsonNode(),
            ["fx"] = EffectsOf(unit),
            ["cd"] = CdsOf(unit),
            ["ind"] = indicators.TryGetValue(unit.Persist(), out var indicator) ? indicator : null,
        };
    }

    // The roster whole: each unit's entry as it was last sent (cloned - a node goes under one parent only).
    private string FullJson()
    {
        var units = new JsonArray();
        foreach (JsonObject entry in _sentUnits.Values)
            units.Add(entry.DeepClone());
        return units.ToJsonString();
    }

    // The roster's changes: the entries changed (cloned, as above).
    private string ChangedJson()
    {
        var units = new JsonArray();
        foreach (JsonObject entry in _changed)
            units.Add(entry.DeepClone());
        return units.ToJsonString();
    }

    // Owner: the icon over each unit showing its state, if it has one (o_unit_state_indicator's kinds: fleeing - the
    // white flag -, alerted, threatening, suspicious) - its object's name, and how it's shown. A follower's copies have
    // their AI off, so the game's states never put one over them (scr_stateFlee, scr_stateAttack...): it's copied. (Not
    // the speech cloud of the owner's own conversation: that's the owner's.)
    private static Dictionary<Instance, JsonObject> Indicators()
    {
        var result = new Dictionary<Instance, JsonObject>();
        foreach (Instance indicator in Instances.All(GameObjectId.o_unit_state_indicator))
        {
            int obj = indicator.Get("object_index").AsInt;
            if (obj == (int)GameObjectId.o_unit_state_indicator_dialog || Instance.Of(indicator.Get("owner")) is not { IsNone: false } owner)
                continue;
            result[owner.Persist()] = new JsonObject
            {
                ["obj"] = Gm.ObjectGetName(obj),
                ["prey"] = indicator.Get("is_prey_animal").ToJsonNode(),
                ["force"] = indicator.Get("isVisibleForce").ToJsonNode(),
            };
        }
        return result;
    }

    // Follower: a copy's state icon made the owner's: the one it had taken away, the owner's put over it.
    private static void SetIndicator(Instance unit, JsonObject? wanted)
    {
        Game.CallScript("scr_stateIndicatorDestroy", default, unit);
        if (wanted?["obj"]?.GetValue<string>() is not { } name || Gm.AssetGetIndex(name) is var obj && obj < 0)
            return;
        Instance made = Instance.Of(Game.CallScript("scr_stateIndicatorCreate", default, obj, unit));
        if (!made.Exists)
            return;
        if (wanted["prey"] is { } prey)
            made["is_prey_animal"] = GmValue.FromJsonNode(prey);
        if (wanted["force"] is { } force)
            made["isVisibleForce"] = GmValue.FromJsonNode(force);
    }

    // Follower: the owner's roster made ours, UnitsPerFrame units a frame - each of its units bound to our twin (same
    // object, on the same cell, never bound before) or made, set as the owner has it, and moved through the game's grids.
    // Once the whole roster's done: ours taken out of our turns (the owner runs them), and anything the owner didn't send
    // removed, without its Destroy event (no loot, corpse or kill credit here).
    private void ApplySome()
    {
        if (_roster == null)
            return;
        if (!Gm.InstanceExists(GameObjectId.o_player) || Units.Current() is not { } grids)
        {
            _roster = null;
            return;
        }
        Applying = true;
        try
        {
            for (int done = 0; done < UnitsPerFrame && _next < _roster.Length; done++)
                Profiler.Measure(_context, "area units: unit", () => ApplyUnit(_roster[_next++], grids));
            if (_next < _roster.Length)
                return;
            bool full = !_passIsDelta;
            long[]? removedIds = _passRemoved;
            _roster = null;
            Profiler.Measure(_context, "area units: tidy", () => Tidy(!full, removedIds));
            if (full)
                _hasFull = true;
            // (The whole roster waiting to start goes before the changes queued behind it - the changes came after
            // it was sent, and its pass takes them in their order when it's done. Left to the next Tick to start.)
            if (_waiting != null)
                return;
            // (No roster waiting: the changes that came while the pass ran, the first of them from its start now.)
            if (_pendingDeltas.Count > 0)
            {
                var (entries, removed) = _pendingDeltas[0];
                _pendingDeltas.RemoveAt(0);
                StartPass(entries, delta: true, removed);
            }
        }
        finally { Applying = false; }
    }

    private void ApplyUnit(JsonObject u, Units.Grids grids)
    {
        long hostId = (long)Number(u["id"]);
        int obj = Int(u["obj"]);
        var cell = new Cell(Int(u["x"]), Int(u["y"]));
        // (An owner on an older version still sends its camp's people: ours are our own.)
        if (IsCampObject(obj))
            return;
        Instance unit = _bound.GetValueOrDefault(hostId);
        if (unit.IsNone || !unit.Exists)
        {
            unit = Profiler.Measure(_context, "area units: bind", () => Bind(obj, cell, grids));
            if (unit.IsNone || !unit.Exists)
                return;
            _bound[hostId] = unit;
            // (Never bound before: its AI is still its own - off, and it's one that never acts.)
            if (_everBound.Add(unit) && !unit.Get("ai_is_on").AsBool)
                _aiOff.Add(unit);
            _applied.Remove(unit);
            _passBound = true;
        }
        _pass.Add(unit);
        JsonObject? last = _applied.GetValueOrDefault(unit);
        Set(unit, u, last);
        long now = Environment.TickCount64;
        // Where the owner has it - wherever ours is now, not only when the owner's moved it: ours may have been moved here
        // (a knockback that didn't happen there). Unless we moved it, and the roster's not caught up yet.
        bool hold = false, movedHold = false;
        if (_movedByUs.TryGetValue(unit, out var moved))
        {
            if (moved.Cell == cell || now >= moved.Until)
                _movedByUs.Remove(unit);
            else
                hold = movedHold = true;
        }
        // (Never onto a unit standing on its cell here - our own player above all: in our game we're there, the
        // owner's unit took the cell before it knew, in the race its step and our walk onto one cell allow; a
        // client's stand-in registered in both grids there (UnitGrids) should keep it off ours altogether. A
        // copy of the owner's standing there isn't one: two of its units trading cells overwrite each other in
        // turn, as they always did. Held here, it stays where it was and is put there once the cell frees
        // (RetryHeld) - its entry below already records the owner's cell, so no roster word follows to do it.)
        Instance me = OurPlayer.Instance;
        Instance standing = StandingOn(cell, grids);
        if (!hold && !standing.IsNone && !standing.Equals(unit) && !_bound.Values.Contains(standing))
            hold = true;
        bool poly = false;
        if (!_poly.TryGetValue(unit, out poly))
            _poly[unit] = poly = unit.Get("is_poly_cell").AsBool;
        // (Its body changed: the footprint the entries name isn't the last one's.)
        bool bodyChanged = last == null || !JsonNode.DeepEquals(last["poly"], u["poly"])
            || !JsonNode.DeepEquals(last["placelist"], u["placelist"]);
        bool didMove = false;
        if (!hold && Units.CellOf(unit) != cell)
        {
            // Before the move lands: an owner's unit leaving our 8 surrounding cells by its own step triggers our
            // attack of opportunity here. Its own movement code ran on the owner's game, whose adjacency check
            // only sees the owner's player; this replay is the client's chance to roll and make the attack with its
            // real weapon. A newly bound unit being put where the roster has it isn't a move made by the owner, so
            // it triggers nothing - and neither does a displacement that took no step on the owner's game (a
            // knockback, a pull, a teleport: scr_change_coordinat, where the game's own penalty attack, rolled
            // from scr_turn alone, never runs). The owner carries its own steps as "stepped" on the entry; an
            // older owner's entries have no such word, and there every move counts, as it did. A unit the game
            // gives no penalty attack (the ancient troll: havePenaltyAttack false) provokes none, as on the owner.
            bool ownerMoved = last != null && (Int(last["x"]) != cell.X || Int(last["y"]) != cell.Y);
            bool ownStep = u["stepped"]?.GetValue<bool>() != false;
            Cell from = Units.CellOf(unit), mine = Units.CellOf(me);
            if (ownerMoved && ownStep && !me.IsNone && me.Exists && from.IsNextTo(mine) && !cell.IsNextTo(mine)
                && unit.Get("havePenaltyAttack").AsBool)
                Game.CallScript("scr_penalty_player_attack", unit);
            Units.Move(unit, cell, grids, poly);
            // (Onto one of our Determination marks: struck, as its turn would have had it.)
            Combat.MarkStrikes.Arrived(unit, cell);
            didMove = true;
        }
        // (A big one's whole footprint in the position grid: what its first placement may have missed - the game
        // fills it on a move only, and a copy bound where it already stands never moves.)
        if (poly && (didMove || bodyChanged))
            PolyCells.Occupy(unit);
        // (In both grids at the cell it stands on here (UnitGrids): a copy made or bound where the owner has it
        // never moved above - scr_enemy_create (Bind's making) puts it in the position grid only, and a twin
        // bound on its cell may never have been registered at all - so ours and the owner's other units could
        // walk onto it, and it onto no grid at all once the unit it overwrote there stepped away.)
        UnitGrids.Register(unit, grids);
        if (hold && !movedHold && Units.CellOf(unit) != cell)
            _held[unit.Persist()] = u;
        else if (Units.CellOf(unit) == cell)
            _held.Remove(unit.Persist());
        // Its effects as the owner has them - when they've changed there, or once ours have been left alone long enough
        // for the owner to have what we did.
        bool effectsDue = last == null || !JsonNode.DeepEquals(last["fx"], u["fx"]);
        if (_effectsByUs.TryGetValue(unit, out long until))
        {
            effectsDue = now >= until;
            if (effectsDue)
                _effectsByUs.Remove(unit);
        }
        if (effectsDue && u["fx"] is JsonArray effects)
            MatchEffects(unit, effects);
        _applied[unit] = u;
    }

    // The unit standing on a cell here, by the position grid (culled ones are in it still) - our own player
    // included whether the grid has it or not. None where nobody, or a thing, stands there.
    private Instance StandingOn(Cell cell, Units.Grids grids)
    {
        Instance me = OurPlayer.Instance;
        if (!me.IsNone && me.Exists && Units.CellOf(me) == cell)
            return me;
        Instance occupant = Instance.Of(Game.CallScript("ds_grid_get_ext", grids.Controller, grids.Positions, cell.X, cell.Y, -4));
        if (occupant.IsNone || occupant.IsGone
            || !Gm.ObjectIsAncestor(occupant.Get("object_index").AsInt, (int)GameObjectId.o_unit))
            return default;
        return occupant;
    }

    // Follower: a copy held off the owner's cell (ApplyUnit: a unit stands on it here) put there once the
    // cell is free - we stepped off it, the unit on it was taken away or walked off. Its entry was applied
    // when it was held, so nothing tells us again: the owner sends only what changes there. A copy we
    // moved ourselves meanwhile keeps the roster's word waiting (its hold above).
    private void RetryHeld()
    {
        if (_held.Count == 0 || Units.Current() is not { } grids)
            return;
        long now = Environment.TickCount64;
        foreach (var (unit, entry) in _held.ToList())
        {
            if (unit.IsGone)
            {
                _held.Remove(unit);
                continue;
            }
            if (!unit.Exists)
                continue;   // (culled: back when it's on screen again)
            var cell = new Cell(Int(entry["x"]), Int(entry["y"]));
            if (Units.CellOf(unit) == cell)
            {
                _held.Remove(unit);
                continue;
            }
            if (_movedByUs.TryGetValue(unit, out var moved) && now < moved.Until && moved.Cell != cell)
                continue;
            Instance standing = StandingOn(cell, grids);
            if (!standing.IsNone && !standing.Equals(unit))
                continue;
            Units.Move(unit, cell, grids, unit.Get("is_poly_cell").AsBool);
            Combat.MarkStrikes.Arrived(unit, cell);
            UnitGrids.Register(unit, grids);
            _held.Remove(unit);
            _context.Log($"Unit {Int(entry["id"])} put where the owner has it ({cell}) once its cell was free here");
        }
    }

    // Owner: the effects on a unit that ride the roster (RosterEffects), as [name, duration] pairs.
    private JsonArray EffectsOf(Instance unit)
    {
        var effects = new JsonArray();
        foreach (var effect in RosterEffects(unit))
            effects.Add(new JsonArray(effect.Name, effect.Duration));
        return effects;
    }

    // The effects on a unit that ride the roster: the ones that show - not the game's invisible workings, which each
    // game makes for its own units alike - and the net. The net (o_db_net) is a state (the net seen on the unit is an
    // on-unit sprite it makes), and the game gives it the target rather than the thrower: left out, a follower's copy
    // was taken for an effect of its own and quietly removed a moment after it went on, while the owner's still held
    // the unit. In the roster, the copy is kept as long as the owner has it.
    private static List<GameEffect> RosterEffects(Instance unit)
        => UnitEffects.On(unit).Where(effect => effect.Shown || effect.Name == "o_db_net").ToList();

    // Owner: the turns left on a unit's skills (cd), as the game keeps them (map_skills -> skill -> KD) and the skill
    // icons read them (scr_get_value_Dmap). Zeroes are sent too: a cd the owner's finished with must be finished here.
    private static JsonObject CdsOf(Instance unit)
    {
        var cds = new JsonObject();
        if (unit.Get("map_skills").AsDsMap is not { } skills)
            return cds;
        foreach (GmValue key in skills.Keys)
        {
            if (key.Kind != GmKind.String || skills.GetMap(key.AsString) is not { } skill || !skill.Has("KD"))
                continue;
            cds[key.AsString] = skill.Get("KD", 0).AsReal;
        }
        return cds;
    }

    // Follower: the owner's cds put on our copy's skills - the same map entry scr_set_kd writes. A copy's own turns
    // never run, so nothing here takes a turn off a cd: every change comes from the owner's roster.
    private static void SetCds(Instance unit, JsonObject cds)
    {
        if (unit.Get("map_skills").AsDsMap is not { } skills)
            return;
        foreach (var (name, value) in cds)
        {
            if (value == null || skills.GetMap(name) is not { } skill || !skill.Has("KD"))
                continue;
            skill["KD"] = Math.Max(0, Number(value));
        }
    }

    // Follower: a copy's effects made the owner's - each of the owner's there with its duration (made as the game makes one,
    // from the copy itself, if it isn't), and any the owner hasn't taken off. (The durations are the rule's word already -
    // stretched where they were made - so the making is held inside the status-length rule: without the hold, every map's
    // enter stretched the copy's long statuses again, once a time.)
    private void MatchEffects(Instance unit, JsonArray hosts)
    {
        var ours = RosterEffects(unit);
        using (Clock.StatusLength.Hold())
        {
            foreach (JsonNode? entry in hosts)
            {
                if (entry is not JsonArray { Count: 2 } pair || pair[0]?.GetValue<string>() is not { } name)
                    continue;
                double duration = Number(pair[1]);
                int at = ours.FindIndex(e => e.Name == name);
                if (at >= 0)
                {
                    if (ours[at].Duration != duration)
                    {
                        Instance effect = ours[at].Instance;
                        effect["duration"] = duration;
                    }
                    ours.RemoveAt(at);
                    continue;
                }
                Instance made = UnitEffects.Create(name, unit, duration);
                if (!made.IsNone && made.Exists)
                    made["duration"] = duration;
            }
        }
        // (A net's drop of a net item when it ends is the owner's: a follower's copy drops none - the owner's item
        // comes to us as loot. Set before any of them go below: a copy taken off here would drop one as well.)
        foreach (var effect in UnitEffects.On(unit))
            if (effect.Name == "o_db_net" && effect.Instance.Exists)
            {
                Instance net = effect.Instance;
                net["netDropOnDestroy"] = false;
            }
        // (Not one our own player put on it - a debuff of ours, a spell's mark: ours to keep, whatever the owner reports.
        // Taken off here, Wormhole's mark went with it a turn after it was cast - its Destroy clears the mark.)
        foreach (var effect in ours)
            if (effect.Instance.Exists && !Combat.CombatSync.IsOursDeep(effect.Instance.Get("owner")))
                effect.Instance.Destroy();
    }

    // One of the owner's units we have none bound to: our twin (same object, never bound) on the same cell - or, if
    // there's none, the nearest within TwinReach cells (one that's wandered a step or two here meanwhile: made anew beside
    // it, the two stood side by side) - from a table of our unbound units made once a pass; or a new one.
    private const int TwinReach = 4;
    private Instance Bind(int obj, Cell cell, Units.Grids grids)
    {
        if (_unbound == null)
        {
            int playerObject = _playerObject();
            _unbound = new();
            foreach (Instance local in Instances.All(GameObjectId.o_enemy))
            {
                if (_everBound.Contains(local) || ObjectOf(local) == playerObject || IsCampPerson(local))
                    continue;
                var key = (ObjectOf(local), Units.CellOf(local));
                if (!_unbound.TryGetValue(key, out var list))
                    _unbound[key] = list = new();
                list.Add(local);
            }
        }
        if (_unbound.TryGetValue((obj, cell), out var twins))
            while (twins.Count > 0)
            {
                Instance twin = twins[^1];
                twins.RemoveAt(twins.Count - 1);
                if (!_everBound.Contains(twin) && twin.Exists)
                    return twin;
            }
        // (Nearest first, by cells: the greater of the two distances.)
        (int Distance, Cell Cell, Instance Unit)? near = null;
        foreach (var ((o, at), list) in _unbound)
        {
            if (o != obj || list.Count == 0)
                continue;
            int distance = Math.Max(Math.Abs(at.X - cell.X), Math.Abs(at.Y - cell.Y));
            if (distance <= TwinReach && (near == null || distance < near.Value.Distance))
                near = (distance, at, list[^1]);
        }
        if (near is var (_, nearCell, nearest) && nearest.Exists && !_everBound.Contains(nearest))
        {
            _unbound[(obj, nearCell)].Remove(nearest);
            return nearest;
        }
        Instance made = Units.Create(obj, FreeCellNear(cell, grids));
        RoomDefaults(made);
        return made;
    }

    // The cell a new copy is made on: the owner's, unless a unit stands on it here - ours above all (the
    // owner took the cell before it knew we're there: made on it, the copy stood on our player, its
    // position-grid entry overwriting ours). scr_enemy_create takes its cell whoever's on it, so a taken
    // cell's copy is made on the nearest free one round it and held there (ApplyUnit's hold) until the
    // cell is ours to take. Free: no unit of ours on it (culled ones count - still in the world), and no
    // wall or thing (1000000 in the cleangrid).
    private Cell FreeCellNear(Cell cell, Units.Grids grids)
    {
        if (!CellTaken(cell, grids))
            return cell;
        for (int radius = 1; radius <= 3; radius++)
            for (int dx = -radius; dx <= radius; dx++)
                for (int dy = -radius; dy <= radius; dy++)
                {
                    if (Math.Max(Math.Abs(dx), Math.Abs(dy)) != radius)
                        continue;
                    var candidate = new Cell(cell.X + dx, cell.Y + dy);
                    if (!CellTaken(candidate, grids))
                        return candidate;
                }
        return cell;
    }

    // Whether a unit stands on a cell here, or a wall or a thing does.
    private bool CellTaken(Cell cell, Units.Grids grids)
    {
        Instance me = OurPlayer.Instance;
        if (!me.IsNone && me.Exists && Units.CellOf(me) == cell)
            return true;
        if (Instances.All(GameObjectId.o_enemy, includeCulled: true).Any(u => !u.IsGone && Units.CellOf(u) == cell))
            return true;
        GmValue clean = UnitGrids.CleanGrid(grids);
        return clean.Kind != GmKind.Real
            || cell.X < 0 || cell.Y < 0
            || cell.X >= Game.CallBuiltin("ds_grid_width", clean).AsInt
            || cell.Y >= Game.CallBuiltin("ds_grid_height", clean).AsInt
            || Game.CallBuiltin("ds_grid_get", clean, cell.X, cell.Y).AsReal == 1000000;
    }

    // What a unit placed in a room gets from the room's creation code, and one we make has never had - given the game's
    // own default, so its AI can run it when it's handed back to us (Release). A town NPC's work routine
    // (o_village_standing's do_peasant_work) reads is_work, which only rooms set: unset, the game stopped with "bool
    // argument is unset" on the copy's first turn of its own.
    private static void RoomDefaults(Instance unit)
    {
        if (unit.IsNone || !unit.Exists)
            return;
        if (unit.Get("is_work").IsUndefined)
            unit["is_work"] = false;
    }

    // A whole roster done: ours out of our turns - between turns only, the turn may be walking the list; only when a
    // unit's new to us or the list has changed since - and the units the owner didn't send gone. A roster's changes
    // done instead: ours out of our turns the same way, and the units the owner named gone - the changes say
    // nothing of the rest, so they stay.
    private void Tidy(bool delta, long[]? deltaRemoved)
    {
        if (delta)
        {
            foreach (Instance unit in _pass)
                _current.Add(unit);
            if (deltaRemoved != null)
                foreach (long id in deltaRemoved)
                    if (_bound.Remove(id, out Instance gone))
                    {
                        _current.Remove(gone);
                        RemoveUnit(gone);
                    }
        }
        else
        {
            _current.Clear();
            _current.UnionWith(_pass);
        }
        int turns = Units.TurnsCount();
        if (_passBound || turns != _turnsSize)
        {
            Units.RemoveFromTurns(_current.Contains);
            _turnsSize = Units.TurnsCount();
        }
        if (delta)
            return;
        int playerObject = _playerObject();
        // (Not a player's stand-in, nor our player's summon: ours - SummonSync. Nor the camp's people: ours too.)
        var removed = new List<string>();
        foreach (Instance gone in Instances.All(GameObjectId.o_enemy).Where(unit => !_current.Contains(unit) && ObjectOf(unit) != playerObject
            && !SummonSync.IsOurs(unit) && !IsCampPerson(unit)).ToList())
        {
            removed.Add(Gm.ObjectGetName(ObjectOf(gone)));
            RemoveUnit(gone);
        }
        // (What the owner has decides what's here - a unit dead there, alive here, or the reverse: #35.)
        if (removed.Count > 0)
            _context.Log($"Units here the owner doesn't have, removed: {string.Join(", ", removed)}");
    }

    // One of the owner's units we have no more (the owner said it gone, or its roster doesn't have it) removed.
    // Its buffs and its passive skills go out quietly, their Destroy events skipped - see KillEffects and
    // KillPassiveSkills: the events are the game's own death's bookkeeping, and a unit taken out quietly has
    // none of it coming. Its own on-unit effects - a torch's flame and light - go with theirs instead, the
    // game's death taking them the same way (scr_onUnitEffectsDestroy below): their light must not hang where
    // the unit stood.
    private void RemoveUnit(Instance gone)
    {
        // A removal can arrive after the local copy died. Forget it even when there's nothing left to destroy.
        _applied.Remove(gone);
        _objectOf.Remove(gone);
        _poly.Remove(gone);
        _held.Remove(gone);
        _movedByUs.Remove(gone);
        _effectsByUs.Remove(gone);

        // A culled copy still needs to leave the grids and turn list. Units.Remove only handles active units.
        if (gone.IsCulled)
            CullingList.Release(gone);
        if (!gone.Exists)
            return;

        // Its Explore window goes first, as the game's own enemy death does (o_enemy's Destroy: scr_exploreMenuClose).
        // We take a copy out without its Destroy event, so the window would stay open - and its skill icons hold the
        // copy's skill maps, which go with the copy below. The next draw would read a map that is gone ("Data structure
        // with index does not exist", from o_skill_ico's Draw through scr_get_value_Dmap).
        Game.CallScript("scr_exploreMenuClose", default, gone.Id);
        // The window's skill icons are shut as well, and directly - see CloseExplore: the game's close (above) alone
        // was not enough once.
        CloseExplore(gone);
        // Its effects go out quietly, their Destroy events skipped. The events are the game's own death's bookkeeping
        // (o_enemy's Destroy takes the buffs with theirs) - for a unit taken out quietly none of it is wanted: what
        // they do reaches the unit's skill instances. The darkness a torch-bearer fights by (o_db_dark) puts the torch
        // away as it goes (scr_enemy_toggle_torch), and that re-runs the mob's setup (scr_param) and changes its skill
        // sets (scr_enemy_change_skill_set) - is_open set across the passive-skill instances the unit's skill_sets_map
        // holds by id. Those ids die with the skills, taken at once just below (KillPassiveSkills), and stay in the
        // map till the unit's CleanUp frees it - so any of these events running after them stops the game on a dead
        // id ("Variable set failed is_open - read only variable?", a client's kill of a torch-bearing dark one - and
        // again after the effects were moved ahead of the skills for it: the taking of the effects itself, Units.Remove
        // walking them a second time inside, a destruction the frame had held over - each of these could run the events
        // past the skills). The game never sets that is_open on dead instances, because it never destroys a unit's
        // effects after its skills: the order is its death's, and this is no death. The effects' own data is taken by
        // their CleanUp, and the ids they leave in the unit's buffs list go with the unit's lists (scr_enemy_destruct).
        KillEffects(gone);
        // Closing the window and destroying effects can run game callbacks. The next script needs a live self.
        if (!gone.Exists)
            return;
        // Its own on-unit effects - a torch-bearer's flame and light (scr_enemy_toggle_torch's, or the object's own,
        // as o_bandit_torch's are), a lantern's - go with their Destroy events, as the game's death takes them
        // (scr_onUnitEffectsDestroy, o_unit's Destroy): each light effect's light child is destroyed with it
        // (o_onUnitEffectLight's Destroy). The quiet taking above reaches only the buffs - matched by their target,
        // while these are matched by their owner, on the unit's own effects list - and left on a unit taken out
        // quietly, a torch's light hangs where the unit stood: scr_light_grid_turn_update reads a light whose parent
        // is gone at the light's own x / y. Their events are no death's bookkeeping - scr_onUnitEffectRemove on the
        // unit while it lives, the light's own destroy - so they run safely here, before the skills go.
        Game.CallScript("scr_onUnitEffectsDestroy", gone);
        // Its passive skills die with it here, at once - left to Units.Remove's own taking of them, they'd only be
        // marked for the frame's end (the game's instance_destroy's second word) and outlive it: a tick of theirs
        // still this frame - a hive's reading its health - would find its owner gone, and stop the game ("REAL
        // argument incorrect type undefined", the Mannshire orchard's beehive, on a place's second player). The
        // owner's still alive as they go: their own events read it freely.
        KillPassiveSkills(gone);
        Units.Remove(gone);
    }

    // A unit's Explore window - the one the game opens on a Shift-hover's click (o_enemy's Mouse: its
    // global.unit_inspect_id) - shut for good before the unit goes: the window closed as the game's own enemy death
    // closes it (o_enemy's Destroy: scr_exploreMenuClose), its skill icons shut and taken, and the cursor's inspect
    // target cleared if it was the unit. The game's close alone was not enough once: a host was inspecting the very
    // unit it was killing, and died in the draw of one of the window's icons - on a skill map the unit's destruction
    // (its CleanUp, scr_enemy_destruct) had taken by then, the whole room torn down from inside that draw (its
    // CleanUp events, one after another, till a chest's took a list twice - an access violation). Each icon the
    // window's render made (o_exploreRender) holds one of the unit's skill data maps itself - the window's refresh
    // puts the unit's own map_skills entry on it, a shared map, not a copy - and draws it: o_skill's Draw performed
    // through the icon's, reading the map for the skill's cooldown (scr_get_value_Dmap). Whether the game's close
    // missed the window, or the window's icons drew out the very frame they were destroyed in (a destruction is at
    // the frame's end: the game's instance_destroy's second word - see KillPassiveSkills), an icon of the unit's was
    // still about to draw. So each is closed - is_open false, the game's own "not drawn" (o_skill_ico's Draw draws
    // nothing of an enemy skill not open) - and destroyed without its Destroy event (its CleanUp takes its own maps
    // only; the shared ones are the unit's, gone with it). The player's own icons answer to owner 5376, an object,
    // and stand: only the unit's fall here. A window of the unit's the game's close may still have missed is
    // destroyed outright, with the Destroy event the game's own close destroys it by (its user event 15:
    // instance_destroy) - which takes the window's children, the slots it froze and its escape-button entry. A
    // window of another unit's stands: only this one's go. The cursor's inspect target, if it was the unit: left
    // pointing at a unit that's no more, a Shift-hover held where it stood would keep naming it, and the game's
    // window-open on it reads the unit that isn't (scr_exploreMenuOpen's `with (arg0)` on an id that's gone).
    private static void CloseExplore(Instance gone)
    {
        gone = gone.Persist();
        foreach (Instance icon in Instances.All(Gm.AssetGetIndex("o_skill_ico")))
            if (icon.Exists && Instance.Of(icon.Get("owner")).Persist().Equals(gone))
            {
                icon["is_open"] = false;
                icon.Destroy(runDestroyEvent: false);
            }
        foreach (Instance window in Instances.All(Gm.AssetGetIndex("o_exploreMenu")))
            if (window.Exists && Instance.Of(window.Get("unit")).Persist().Equals(gone))
                window.Destroy();
        if (Instance.Of(Game.Global["unit_inspect_id"]).Persist().Equals(gone))
            Game.Global["unit_inspect_id"] = -4;
    }

    // A unit's effects, destroyed at once and without their Destroy events (see RemoveUnit): each of them its
    // owner's while it lived. UnitEffects.RemoveAll would run the events - the game's own death's bookkeeping
    // (o_enemy's Destroy takes the buffs with theirs) - and one of them, the torch's putting away, reaches the
    // unit's skill instances (is_open set across its skill sets' ids); taken after the skills, it stops the game
    // on a dead id. A quiet removal wants none of the events: the unit's lists, where the events undo the
    // effects' entries, go with the unit itself (scr_enemy_destruct).
    private static void KillEffects(Instance unit)
    {
        if (unit.IsNone || !unit.Exists)
            return;
        Instance owner = unit.Persist();
        foreach (Instance effect in Instances.All(Gm.AssetGetIndex("c_abstract_states"), includeCulled: true))
            if (effect.Exists && Instance.Of(effect.Get("target")).Persist().Equals(owner))
                effect.Destroy(runDestroyEvent: false);
    }

    // A unit's passive skills, destroyed at once (see Tidy): each of them its owner's while it lived.
    private static void KillPassiveSkills(Instance unit)
    {
        if (unit.IsNone || !unit.Exists)
            return;
        Instance owner = unit.Persist();
        foreach (Instance skill in Instances.All(GameObjectId.o_skill_passive, includeCulled: true))
            if (skill.Exists && Instance.Of(skill.Get("owner")).Persist().Equals(owner))
                skill.Destroy(runDestroyEvent: false);
    }

    // Whether an object is one of the caravan camp's people (CampPeople, or one of theirs - each follower's own object).
    private bool IsCampObject(int obj)
    {
        if (!_campPerson.TryGetValue(obj, out bool person))
            _campPerson[obj] = person = CampPeople.Any(camp => obj == (int)camp || Gm.ObjectIsAncestor(obj, (int)camp));
        return person;
    }

    // Whether a unit is one of the caravan camp's people - and the coop's chickens, which are the village's chicken
    // object: the camp's are told apart by the preset they came from.
    private bool IsCampPerson(Instance unit)
        => IsCampObject(unit.Get("object_index").AsInt)
            || unit.Get("roomEntityPresetTag") is { Kind: GmKind.String } tag && tag.AsString == CoopChickens;

    // A unit's object (it never changes: read once).
    private int ObjectOf(Instance unit)
    {
        if (!_objectOf.TryGetValue(unit, out int obj))
            _objectOf[unit] = obj = unit.Get("object_index").AsInt;
        return obj;
    }

    // A unit set as the owner has it: its AI off, its health, state and animation - what's changed since last (all of it
    // the first time: last null).
    private void Set(Instance unit, JsonObject u, JsonObject? last)
    {
        bool Changed(string key) => last == null || !JsonNode.DeepEquals(last[key], u[key]);
        // (Every time: the game may switch it back on.)
        unit["ai_is_on"] = false;
        if (Changed("hp"))
            unit["HP"] = Math.Max(1, Number(u["hp"]));
        if (Changed("state"))
            unit["state"] = u["state"]?.GetValue<string>() ?? "";
        if (Changed("cd") && u["cd"] is JsonObject cds)
            SetCds(unit, cds);
        if (Changed("sleeping"))
            unit["is_sleeping"] = GmValue.FromJsonNode(u["sleeping"]);
        if (Changed("neutral"))
            unit["is_neutral"] = GmValue.FromJsonNode(u["neutral"]);
        // (Whether an NPC is hostile to the players - what the game goes by to attack it, not talk to it, on a click and
        // in the cursor.)
        if (Changed("playerEnemy") && u["playerEnemy"] is { } playerEnemy && !unit.Get("is_player_enemy").IsUndefined)
            unit["is_player_enemy"] = GmValue.FromJsonNode(playerEnemy);
        if (Changed("look") && u["look"] is JsonObject look)
            foreach (var (key, value) in look)
                if (!unit.Get(key).IsUndefined && Number(value) is var sprite && (sprite < 0 || IsAssetSprite((int)sprite)))
                    unit[key] = sprite;
        if (Changed("npcName"))
            unit["name"] = GmValue.FromJsonNode(u["npcName"]);
        if (Changed("flip"))
        {
            double scaleX = Math.Abs(unit.Get("image_xscale").AsReal);
            unit["image_xscale"] = u["flip"]?.GetValue<bool>() == true ? -scaleX : scaleX;
        }
        // The unit's current animation is part of its state: idle / fight / work / sleep sprites may differ between two
        // games' spawns even when the object and AI state match.
        if (Number(u["sprite"]) is var shown && IsAssetSprite((int)shown)
            && (Changed("sprite") || Changed("lifeAnimation")
                || unit.Get("sprite_index").AsReal != shown || unit.Get("spr").AsReal != shown
                || !unit.Get("is_life").Equals(GmValue.FromJsonNode(u["lifeAnimation"]))))
        {
            unit["sprite_index"] = shown;
            // (As scr_npc_change_animation: the sprite it renders, and whether it's in its normal unit animation - a
            // work or sleep pose isn't.)
            unit["spr"] = shown;
            unit["is_life"] = GmValue.FromJsonNode(u["lifeAnimation"]);
            // (Its highlight sprite, which goes by the sprite it shows.)
            Game.CallScript("scr_set_hl", unit);
            ShowScenery(unit, (int)shown);
        }
        if (Changed("frame"))
            unit["image_index"] = Number(u["frame"]);
        if (Changed("speed") || unit.Get("image_speed").AsReal != Number(u["speed"]))
            unit["image_speed"] = Number(u["speed"]);
        if (Changed("angle"))
            unit["image_angle"] = Number(u["angle"]);
        if (Changed("alpha"))
            unit["image_alpha"] = Number(u["alpha"]);
        // (Hidden or shown as the owner has it: a copy's own AI is off, so a town NPC hidden for the night here stayed
        // hidden after the owner's came out in the morning.)
        if (Changed("yscale") && u["yscale"] is { } yscale)
            unit["image_yscale"] = Number(yscale);
        if (Changed("hidden") && u["hidden"] is { } hidden && !unit.Get("isHidden").IsUndefined)
            Game.CallScript("scr_unitRenderHiddenUpdate", default, unit, GmValue.FromJsonNode(hidden).AsBool);
        if (Changed("penaltyAttack") && u["penaltyAttack"] is { } penaltyAttack)
            unit["havePenaltyAttack"] = GmValue.FromJsonNode(penaltyAttack);
        if (Changed("poly") && u["poly"]?.GetValue<bool>() is bool isPoly && unit.Get("is_poly_cell").AsBool != isPoly)
        {
            unit["is_poly_cell"] = isPoly;
            _poly.Remove(unit);
        }
        if (Changed("placelist") && u["placelist"] is JsonArray offsets)
            unit["placelist"] = GmValue.FromJsonNode(offsets);
        if (Changed("ind"))
            SetIndicator(unit, u["ind"] as JsonObject);
    }

    // What a unit's own AI does to the scenery as it changes pose - off on a copy, so done here from the pose it's given.
    // Osbrook's smith hides the anvil's front (o_blacksmithpart02) while he hammers at it, so his work sprite is seen,
    // and shows it again as he leaves it (o_npc_smith_osbrook's do_smith_work); left showing, it covered him.
    private static void ShowScenery(Instance unit, int sprite)
    {
        if (unit.Get("object_index").AsInt != (int)GameObjectId.o_npc_smith_osbrook)
            return;
        bool hammering = sprite == (int)Sprite.s_blacksmith_01_work01;
        foreach (Instance part in Instances.All(GameObjectId.o_blacksmithpart02))
            part.Set("visible", !hammering);
    }

    private bool IsAssetSprite(int sprite)
    {
        if (sprite < 0)
            return false;
        if (!_assetSprites.TryGetValue(sprite, out bool asset))
            _assetSprites[sprite] = asset = Draw.SpriteExists(sprite) && Gm.AssetGetIndex(Draw.SpriteName(sprite)) == sprite;
        return asset;
    }

    private static double Number(JsonNode? node) => GmValue.FromJsonNode(node).AsReal;
    private static int Int(JsonNode? node) => (int)Number(node);
}
