using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.World;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Ores;

// Ore veins (c_ore_parent's kinds: copper, iron, silver, gold) where players are together. A vein is made by
// its spawner (c_ore_spawner) as the place is built - whether one is made at a spawner at all, and which ore it
// is, rolled in each game on its own - and mined with a pickaxe in each game on its own (its user event 0: the
// pickaxe's damage off its HP, its stage breaking at 0, ore and stone dropped, mined out at its last stage).
// So the same spawner held different veins in different games, and one player's mining left the others' veins
// whole - and the ore a follower mined out was struck from its game as loot the place's owner didn't have
// (LootSync: counted as the miner's drop there, like a butchered corpse's meat).
// - The place's owner (AreaOwnership) is the roster: as players come together (and every so often after), it
//   sends every vein it has, as it stands (Roster) - matched by position, the spawner's place. A follower's
//   vein there is made to match it (its kind replaced if its own roll differed, made if it has none, taken
//   away if the owner has none there), stages and mined-out included. A vein made to match is stamped as its
//   spawner stamps its own (room-entity type/tag/preset and hash): the place's save keeps a vein by that
//   stamp - on the next load the game's static check takes away every vein whose hash its save doesn't have,
//   and a roster-made vein without the stamp was in no save at all, so the vein was gone.
// - Mining one (ours: its HP gone down at the swing) is damage to the others (Damage): taken off theirs, and
//   at 0 its stage breaks there as it did here (its image speed let run, its animation end advancing its
//   sprite or mining it out - the game's own code, in every game alike). Two mining one at once add up.
// Matched by position: every game builds a place (and its spawners) alike. Where nobody else is, nothing's
// sent: leaving, the place's save is (WorldSync). The ore itself is ground loot (LootSync).
public sealed class OreSync
{
    private const int Interval = 6;
    // (Frames in a place before its veins are looked for: a place's spawners run as it opens.)
    private const int Settle = 30;
    // How often the owner says its roster anew, changed or no: a roster missed, or a vein made here after the
    // last one, is made straight at the next.
    private const long RosterMs = 15000;

    // c_ore_parent's index (by name, once: no generated enum member is counted on for a parent).
    private static int _oreParent = -2;

    private static int OreParentIndex => _oreParent == -2 ? _oreParent = Gm.AssetGetIndex("c_ore_parent") : _oreParent;

    // Whether this is an ore vein (c_ore_parent or one of its kinds) - ChestSync leaves these alone (a vein is
    // no container to open: mined out reads as opened there, and its contents say nothing of its stages).
    internal static bool IsVein(Instance thing)
    {
        if (thing.IsNone || OreParentIndex < 0)
            return false;
        int obj = thing.Get("object_index").AsInt;
        return obj == OreParentIndex || Gm.ObjectIsAncestor(obj, OreParentIndex);
    }

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly AreaOwnership _ownership;
    private readonly Func<bool> _inSharedWorld;
    private int _frame;
    // The place we're keeping, and who else was there; frames in this place so far; the owner's roster to send
    // once settled; what came before we'd settled; damage for veins not here yet; each swing's HP before it
    // (mining hooks nest); veins being made from the owner's roster (their creation swing is no mining to send).
    private string? _place;
    private string _others = "";
    private int _settled;
    private bool _snapshotDue;
    private long _rosterAt;
    private readonly List<(RemotePlayer From, OrePacket Packet)> _early = new();
    private readonly Dictionary<string, double> _pendingDamage = new();
    private readonly Stack<double> _mining = new();
    private int _creating;

    public OreSync(ModContext context, Session session, AreaOwnership ownership, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        session.On<OrePacket>(Receive);
        // (Mining a vein: its user event 0 - ours runs only for our player's swing. Its HP before and after:
        // what it lost is the damage to send. The swing its own creation makes (its Create tries the event)
        // is no mining of ours.)
        context.OnCode("gml_Object_c_ore_parent_Other_10",
            before: (vein, _) =>
            {
                _mining.Push(!vein.IsNone && vein.Get("hp") is { Kind: GmKind.Real } hp ? hp.AsReal : double.NaN);
                return false;
            },
            after: (vein, _) =>
            {
                if (_mining.Count == 0)
                    return;
                double was = _mining.Pop();
                if (_creating > 0 || vein.IsNone || !vein.Exists || double.IsNaN(was))
                    return;
                if (vein.Get("hp") is { Kind: GmKind.Real } now && now.AsReal < was)
                    Mined(vein, was - now.AsReal);
            });
    }

    public string DevSummary => $"{(_place ?? "-")}: {_pendingDamage.Count} damage waiting";

    public void Clear()
    {
        _place = null;
        _others = "";
        _settled = 0;
        _snapshotDue = false;
        _rosterAt = 0;
        _early.Clear();
        _pendingDamage.Clear();
        _mining.Clear();
        _creating = 0;
    }

    public void Tick()
    {
        string? place = OurPlayer.State()?.Place;
        var here = place == null
            ? new List<int>()
            : _session.Players.Where(p => p.State?.Place == place).Select(p => p.Slot).OrderBy(s => s).ToList();
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || place == null || here.Count == 0 || Rooms.IsChanging)
        {
            if (_place != null)
                Clear();
            return;
        }
        string others = string.Join(",", here);
        bool fresh = place != _place || others != _others;
        if (place != _place)
        {
            // (What's come for it already stays.)
            var early = _early.Where(e => e.Packet.Place == place).ToList();
            Clear();
            _place = place;
            _early.AddRange(early);
        }
        _others = others;
        if (fresh)
            _snapshotDue = true;
        if (_settled < Settle)
        {
            if (++_settled < Settle)
                return;
            foreach (var (from, packet) in _early)
                Take(from, packet);
            _early.Clear();
        }
        else if (!_snapshotDue && ++_frame % Interval != 0)
            return;
        ApplyPendingDamage();
        // (Players come together, and every so often after: the owner's veins, as they stand.)
        bool owner = _ownership.Place == place && _ownership.Role == AreaRole.Owner;
        if (owner && (_snapshotDue || Environment.TickCount64 - _rosterAt >= RosterMs))
            SendRoster(place, _snapshotDue);
        _snapshotDue = false;
    }

    // ---- ours ----

    // Ours just mined: the damage to the others, if any are here.
    private void Mined(Instance vein, double damage)
    {
        if (_place == null || OurPlayer.State()?.Place != _place)
            return;
        if (!_session.Players.Any(p => p.State?.Place == _place))
            return;
        _session.Send(new OrePacket(_place, OreKind.Damage, KeyOf(vein), damage, ""));
    }

    // The owner's veins, as they stand (culled ones too: woken to read, put back).
    private void SendRoster(string place, bool fresh)
    {
        var states = Veins().Select(v => Read(v)).OfType<OreState>()
            .GroupBy(s => s.Key).Select(g => g.First()).OrderBy(s => s.Key).ToArray();
        _session.Send(new OrePacket(place, OreKind.Roster, "", 0, JsonSerializer.Serialize(states)));
        _rosterAt = Environment.TickCount64;
        if (fresh)
            _context.Log($"Ore veins here: sent {states.Length} as the place's owner has them");
    }

    private IEnumerable<Instance> Veins()
        => OreParentIndex < 0 ? Enumerable.Empty<Instance>() : Instances.All(OreParentIndex, includeCulled: true);

    // A vein's state as it stands (woken if culled, back after: its variables are read as it's woken).
    private static OreState? Read(Instance vein)
        => Awake(vein, () =>
        {
            if (!vein.Exists || vein.Get("hp") is not { Kind: GmKind.Real } hp)
                return (OreState?)null;
            var state = new OreState(
                Gm.ObjectGetName(vein.Get("object_index").AsInt),
                vein.Get("x").AsReal, vein.Get("y").AsReal, hp.AsReal,
                vein.Get("sprite_index").AsReal, vein.Get("is_execute").AsBool,
                StampOf(vein, "roomEntityType", "static"), StampOf(vein, "roomEntityTag", "room"),
                StampOf(vein, "roomEntityPresetTag", "default"));
            return state.Valid ? state : null;
        });

    // ---- theirs ----

    private void Receive(RemotePlayer from, OrePacket packet)
    {
        if (!Gm.InGame || packet.Place != OurPlayer.State()?.Place)
            return;
        // (Not settled in yet: when we are.)
        if (_place != packet.Place || _settled < Settle || Rooms.IsChanging)
        {
            _early.Add((from, packet));
            return;
        }
        Take(from, packet);
    }

    private void Take(RemotePlayer from, OrePacket packet)
    {
        if (packet.Kind == OreKind.Damage)
        {
            if (packet.Amount > 0 && double.IsFinite(packet.Amount))
                ApplyDamage(packet.Key, packet.Amount);
            return;
        }
        if (packet.Kind != OreKind.Roster)
            return;
        // (The roster is the place owner's word: taken from it alone, never by the owner - and taken while
        // only told we're alone yet, before the word of who runs the place reaches us: only the owner sends one.)
        if (_ownership.Place != _place || _ownership.Role == AreaRole.Owner
            || (_ownership.Role == AreaRole.Follower && from.Slot != _ownership.Owner)
            || (_ownership.Role == AreaRole.Alone && from.Slot == _session.Slot))
            return;
        ApplyRoster(packet.Data);
    }

    // Damage at a vein: off its HP, and at 0 its stage breaks - its image speed let run, its animation end
    // advancing its sprite or mining it out, as the swing that broke it did in the miner's game. Not here yet
    // (off screen in a place still opening): kept for when it is.
    private void ApplyDamage(string key, double amount)
    {
        Instance vein = Find(key);
        if (vein.IsNone)
        {
            _pendingDamage[key] = _pendingDamage.GetValueOrDefault(key) + amount;
            return;
        }
        Awake(vein, () =>
        {
            if (vein.Get("is_execute").AsBool)
                return true;
            double hp = vein.Get("hp").AsReal - amount;
            vein["hp"] = hp;
            if (hp <= 0 && vein.Get("image_speed").AsReal == 0)
                vein["image_speed"] = 1;   // (its stage breaks: the animation end does the rest)
            return true;
        });
    }

    private void ApplyPendingDamage()
    {
        if (_pendingDamage.Count == 0)
            return;
        foreach (string key in _pendingDamage.Keys.ToList())
        {
            Instance vein = Find(key);
            if (vein.IsNone)
                continue;
            double amount = _pendingDamage[key];
            _pendingDamage.Remove(key);
            ApplyDamage(key, amount);
        }
    }

    // The owner's roster on ours: every vein it has made to match (its kind made or replaced where ours
    // differed, its stage and HP as it stands - ours ahead kept), every one it hasn't got taken away.
    private void ApplyRoster(string json)
    {
        OreState[]? states;
        try { states = JsonSerializer.Deserialize<OreState[]>(json); }
        catch (JsonException) { return; }
        if (states == null || states.Any(s => !s.Valid) || states.Select(s => s.Key).Distinct().Count() != states.Length)
            return;
        var wanted = states.ToDictionary(s => s.Key);
        int made = 0, taken = 0;
        // (Two veins at one spawner here - a roster-made one a save loaded beside the spawner's own rerolled
        // one: one kept (the owner's kind, static as a spawner's is), the rest taken away.)
        var byKey = new Dictionary<string, List<(Instance Vein, OreState State)>>();
        foreach (Instance vein in Veins())
        {
            if (Read(vein) is not { } have)
                continue;
            if (!byKey.TryGetValue(have.Key, out var list))
                byKey[have.Key] = list = new List<(Instance, OreState)>();
            list.Add((vein, have));
        }
        var local = new Dictionary<string, Instance>();
        foreach (var (key, list) in byKey)
        {
            var keeper = list
                .OrderByDescending(e => wanted.TryGetValue(key, out var w) && e.State.Object == w.Object)
                .ThenByDescending(e => e.State.RoomType == "static")
                .First();
            local[key] = keeper.Vein;
            foreach (var (vein, _) in list)
                if (!vein.Equals(keeper.Vein))
                {
                    Destroy(vein);
                    taken++;
                }
        }
        foreach (OreState state in states)
        {
            if (!local.TryGetValue(state.Key, out Instance vein))
            {
                Create(state);
                made++;
                continue;
            }
            if (Read(vein) is not { } have)
                continue;
            // (Its own roll made a different vein here: taken away, the owner's made in its place.)
            if (have.Object != state.Object)
            {
                Destroy(vein);
                Create(state);
                made++;
                continue;
            }
            ApplyState(vein, state);
        }
        foreach (var (key, vein) in local)
        {
            if (wanted.ContainsKey(key))
                continue;
            Destroy(vein);
            taken++;
        }
        if (made + taken > 0)
            _context.Log($"Ore veins here: {made} made as the owner has them, {taken} taken away (the owner has none there)");
    }

    // Another game's word on a vein of the same kind already here. Mined out is mined out everywhere: its last
    // stage's look, its mask gone (its Step: is_execute). Ahead of the owner (a stage further, mined out here)
    // is kept: the owner's word was before our swing - its damage comes to the owner as ours went to the others.
    private static void ApplyState(Instance vein, OreState state)
    {
        Awake(vein, () =>
        {
            Stamp(vein, state);   // (its stamp as the owner's: the save keeps it by it - ours may be a roster-made one)
            if (state.Execute)
            {
                vein["sprite_index"] = state.Sprite;
                vein["hp"] = state.Hp;
                vein["image_speed"] = 0;
                vein["image_index"] = vein.Get("image_number").AsReal - 1;
                vein["is_execute"] = true;
                return true;
            }
            if (vein.Get("is_execute").AsBool)
                return true;   // (mined out here already: kept)
            double sprite = vein.Get("sprite_index").AsReal;
            int mine = StageOf(vein, sprite), theirs = StageOf(vein, state.Sprite);
            if (theirs > mine)
            {
                // (A stage further there: its sprite and HP, breaking if it's at them.)
                vein["sprite_index"] = state.Sprite;
                vein["image_index"] = 0;
                vein["hp"] = state.Hp;
                vein["image_speed"] = state.Hp <= 0 ? 1 : 0;
            }
            else if (theirs == mine)
            {
                // (The same stage: whichever HP is less - both swings counted, neither lost.)
                double hp = Math.Min(vein.Get("hp").AsReal, state.Hp);
                vein["hp"] = hp;
                if (hp <= 0 && vein.Get("image_speed").AsReal == 0)
                    vein["image_speed"] = 1;
            }
            return true;
        });
    }

    private void Create(OreState state)
    {
        int obj = Gm.AssetGetIndex(state.Object);
        if (obj < 0 || !Game.CallBuiltin("object_exists", obj).AsBool)
            return;
        // (Its creation swing not sent: making it tries its user event, as the spawner's does. The owner's
        // word is put over it after, swing and all - stamped as the spawner's veins are, so the place's save
        // keeps it as it keeps theirs (above).)
        Instance made;
        _creating++;
        try
        {
            made = Gm.Create<GameInstance>(state.X, state.Y, 0, (GameObjectId)obj).Instance.Persist();
        }
        finally
        {
            _creating--;
        }
        if (made.IsNone || !made.Exists)
            return;
        Awake(made, () =>
        {
            Stamp(made, state);
            made["sprite_index"] = state.Sprite;
            made["hp"] = state.Hp;
            made["is_execute"] = state.Execute;
            if (state.Execute)
            {
                made["image_speed"] = 0;
                made["image_index"] = made.Get("image_number").AsReal - 1;
            }
            else
            {
                made["image_index"] = 0;
                made["image_speed"] = state.Hp <= 0 ? 1 : 0;
            }
            return true;
        });
    }

    private static void Destroy(Instance vein)
    {
        // (Out of the culling controller's list first, as it's woken: destroyed off screen, it must leave the
        // list - a raw activate would leave its id listed, and the controller's walk would read it gone.)
        CullingList.Release(vein);
        vein.Destroy();
    }

    // The vein at a position key, culled ones too.
    private Instance Find(string key)
    {
        foreach (Instance vein in Veins())
            if (Awake(vein, () => KeyOf(vein)) == key)
                return vein;
        return default;
    }

    // A vein's room-entity stamp var, as its spawner made it (the fallback a dungeon spawner's vein carries).
    private static string StampOf(Instance vein, string name, string fallback)
        => vein.Get(name) is { Kind: GmKind.String } value && value.AsString.Length > 0 ? value.AsString : fallback;

    // A vein made to match the owner's stamped as the owner's is - its type/tag/preset, and its hash (the one
    // the game's own hash script makes of its object and place): the place's save keeps it by these, and the
    // next load's static check (by hash) lets it stand or takes the spawner's rerolled vein away for it.
    private static void Stamp(Instance vein, OreState state)
    {
        vein["roomEntityType"] = state.RoomType;
        vein["roomEntityTag"] = state.RoomTag;
        vein["roomEntityPresetTag"] = state.RoomPreset;
        vein["roomEntityHash"] = Game.CallScript("scr_locationRoomEntityContainersInstanceGetHash", default, vein).AsString;
    }

    // Which stage of its spriteArray a sprite is (-1: not among them).
    private static int StageOf(Instance vein, double sprite)
    {
        using GmArray? stages = vein.Get("spriteArray").AsArray;
        for (int i = 0; stages != null && i < stages.Length; i++)
            if (stages[i].AsReal == sprite)
                return i;
        return -1;
    }

    // A vein's key: its position - the same spawner's vein in every game, whatever ore its roll made of it.
    private static string KeyOf(Instance vein)
        => $"{Math.Floor(vein.Get("x").AsReal)}_{Math.Floor(vein.Get("y").AsReal)}";

    private static T Awake<T>(Instance item, Func<T> action)
    {
        // Out of the culling controller's list as it's woken (a raw activate would leave its id listed -
        // destroyed in here, the controller's walk would read one that's gone), and back into the list as
        // it's put down deactivated again (below): the controller only brings back what its list holds, so
        // deactivated without the list it would never be on screen again - still there, nothing to see.
        bool culled = item.IsCulled;
        if (culled)
            CullingList.Release(item);
        try { return action(); }
        finally
        {
            if (culled && !item.IsNone && item.Exists)
                Recull(item);
        }
    }

    // Back into the culling controller's deactivated list (its cached count with it, as Release left it short),
    // deactivated: brought back by the controller when it's on screen again. No controller to take it: left
    // active - its next walk culls it properly, where deactivating here would strand it off every list.
    private static void Recull(Instance item)
    {
        int controllers = Game.CallBuiltin("instance_number", (int)GameObjectId.o_cullingController).AsInt;
        for (int c = 0; c < controllers; c++)
        {
            Instance controller = Game.CallBuiltin("instance_find", (int)GameObjectId.o_cullingController, c);
            if (controller.IsNone)
                continue;
            GmValue list = controller.Get("deactivatedInstancesList");
            if (list.Kind != GmKind.Real || !Game.CallBuiltin("ds_exists", list, 2).AsBool)
                continue;
            Game.CallBuiltin("ds_list_add", list, item);
            controller.Set("deactivatedInstancesListSize", Game.CallBuiltin("ds_list_size", list).AsInt);
            Game.CallBuiltin("instance_deactivate_object", item);
            return;
        }
    }
}
