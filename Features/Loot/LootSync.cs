using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json.Nodes;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;
using StoneshardMP.Net.Packets;
using StoneshardMP.Net.Worker;

// The game script whose "dropped" log line marks the player's own drops (the patcher makes it hookable).
[assembly: HookScript(nameof(Scripts.scr_actionsLogItem))]

namespace StoneshardMP.Features.Loot;

// Live ground loot where players are together (legacy StoneshardMP's loot sync). The place's owner (AreaOwnership:
// whoever got there first) has the real loot, and the others follow:
// - The owner sends a snapshot of all its loot when a follower arrives (or asks), then every few frames what changed:
//   new loot at once (in the air or not), loot that left (picked up by anyone). Its packets' wire half - the JSON
//   document, the gzip, the packet body - is built off the game's thread where it can be (Net\Worker's ItemWorker):
//   the game's thread captures the loot's state into a job, the worker builds the packet, and the game's thread
//   applies the result and sends it - at most one build in flight, the owner's tables only touched where it's applied.
// - A follower takes it: twins from the same save are bound, the rest made from the owner's data, anything else
//   removed. Its own pickups go to the owner, which removes them too. Its own drops go to the owner, which makes
//   them; they come back in its changes, and the follower's own copy becomes the one synced item. Its own drops are
//   what it drops by itself, the ammo its arrows leave by their target or by the unit one struck, and the items it
//   throws - an item in one of our player's throws (an o_throwed_loot shell of ours carrying it) is ours from the
//   throw's resolution on (Threw), its flight left out of the ground while it's in the air (Carried).
// - Throws are shared: loot goes out the moment it appears, with its throw if it's in the air, and the other game flies
//   its copy along the same arc to the same tile (GroundItem.Flight / Fly).
// Ground items come from StoneForge's GroundItems, off-screen (culled) ones too; the tables are by instance id.
// Loot sync shares no state with a place nobody else is in: there, WorldSync shares it as the location's save.
public sealed class LootSync
{
    // (Every this many frames - often, so a throw is caught early in its arc; a follower asks again for a snapshot
    // after this many checks without one; the first milliseconds after one, loot still turning up is the area loading;
    // a drop window after the "dropped" line; a follower's drop the owner hasn't brought back by then is removed; at
    // most this many of a follower's drops a second - against a runaway loop, not a death: a whole inventory falls at
    // once, and at 10 most of a dead client's things were lost, #74; loot this close to where we dropped it is ours.)
    private const int Interval = 4;
    private const int SnapshotWait = 15;
    private const long SettleMs = 3000;
    private const long DropWindowMs = 1500;
    private const long DropPendingMs = 5000;
    private const int DropsPerSecond = 300;
    private const double DropReach = 80;

    // A follower's flags on loot: came from the other game (never a drop of ours), a drop or not is decided, it is our
    // drop, sent to the owner and waiting for its copy.
    [Flags]
    private enum Mark { FromOwner = 1, Decided = 2, OurDrop = 4, Sent = 8 }

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    private readonly AreaOwnership _ownership;
    private readonly DeathDrops _deathDrops;
    // Used only by the dev tools' manual cleanup. This mark never protects loot from respawning.
    private const string PlayerDrop = "Drop";
    // The owner's packets' wire half, built off the game's thread (Net\Worker) - unless the setting has it off,
    // when it's built right here (ItemWorker.RunInline).
    private readonly ItemWorker _worker;
    private readonly Func<bool> _useWorker;
    // Owner: a build in flight - its capture done, its result not yet applied. Until it is, nothing new is
    // captured: the tables are only touched where the result is applied (ApplyLoot), so one pass at a time,
    // and a failed or refused build costs nothing - the next pass re-derives.
    private bool _jobOutstanding;
    // What a job's entries say of the game's instances (sync id -> instance), kept for the apply - the job
    // itself carries only pure data, and _known is folded from this where the result lands.
    private List<(long Uid, Instance Item)>? _captured;
    // Bumped whenever the tables start over (Reset): a result built of an older generation is of a world
    // we've left, and dropped where it comes back.
    private long _generation;
    private readonly Random _random = new();
    private int _frame;
    private long _dropUntil;
    // Where our arrows just dropped their ammo, and until when that counts as our drop.
    private readonly List<(double X, double Y, long Until)> _shots = new();
    // Our place, and our role there (and whom we follow).
    private string? _place;
    private bool _owning, _following;
    private int _owner = -1;
    // Owner: the followers here (a new one gets a snapshot), and a snapshot owed to everyone.
    private readonly HashSet<int> _followers = new();
    private bool _snapshotOwed;
    private long _dropWindowStart;
    private int _dropCount;
    // Follower: whether we have the owner's snapshot (and when), and checks without one.
    private bool _synced;
    private long _syncedAt;
    private int _waiting;

    // Owner: our loot -> its sync id (what it goes by on the wire); sync id -> our loot, as last sent; our loot -> the
    // drop token of the follower it came from.
    private readonly Dictionary<Instance, long> _uidOf = new();
    private readonly Dictionary<long, Instance> _known = new();
    private readonly Dictionary<Instance, string> _tokenOf = new();
    private long _nextUid;
    // Follower: our loot -> the owner's sync id, and back; our drops sent to the owner (token -> our loot) and when;
    // our marks on loot.
    private readonly Dictionary<Instance, long> _hidOf = new();
    private readonly Dictionary<long, Instance> _map = new();
    private readonly Dictionary<string, Instance> _pending = new();
    // Follower: our drops picked up again before the owner sent them back (their tokens) - it has them still, and would
    // send them back to be made here again: told they're taken as they come (#45: a bag dropped and picked up quickly,
    // with a high ping, was on the ground twice).
    private readonly HashSet<string> _takenPending = new();
    private readonly Dictionary<Instance, long> _sentAt = new();
    private readonly Dictionary<Instance, Mark> _marks = new();
    // Follower/owner: ground items whose data stayed broken even repaired (told once each, not every pass).
    private readonly HashSet<Instance> _brokenLogged = new();
    // Ground items whose data the game stopped reading mid-walk (HasData/RepairData's catch): told once each.
    private readonly HashSet<Instance> _unreadableLogged = new();
    // What never changes about an item, read once: whether it's persistent, whether it's static. (Each read of a culled
    // item walks the room's deactivated instances - thousands - and a static one is woken to be read: every few frames
    // for every item, that was most of a frame.)
    private readonly Dictionary<Instance, bool> _persistent = new();
    private readonly Dictionary<Instance, bool> _static = new();
    // What was on the ground at the last look, and the frame it was in: an item in it isn't gone (no need to ask the
    // game) until the next frame.
    private readonly HashSet<Instance> _present = new();
    private int _presentFrame = -1;
    private long _nextToken;

    public LootSync(ModContext context, Session session, AreaOwnership ownership, Func<bool> inSharedWorld,
        ItemWorker worker, Func<bool> useWorker)
    {
        _context = context;
        _session = session;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        _deathDrops = new DeathDrops(context, inSharedWorld);
        GroundItems.OnAdded(context, MarkPlayerDrop);
        _worker = worker;
        _useWorker = useWorker;
        session.On<LootPacket>((sender, packet) => Profiler.Measure(context, "loot received", () => Receive(sender, packet)));
        Scripts.scr_actionsLogItem.Before(context, call =>
        {
            if (call.Args.Length > 0 && call.Args[0].AsString == "playerDropItems")
                _dropUntil = Environment.TickCount64 + DropWindowMs;
            return false;
        });
        // A drop from our own pockets (user event 15 on an inventory item - worn or carried, by the log line or
        // forced): the window opens here too (a forced drop may never reach that line), and the item's data is
        // made whole first - worn gear can carry a dead nested entry in its data, which the game's drop clone
        // (ds_map_clone, a JSON walk) cannot copy: the clone comes back undefined, the drop aborts and the item
        // is simply gone.
        foreach (string drop in new[] { "gml_Object_o_inv_slot_Other_25", "gml_Object_o_inv_weapon_slot_Other_25", "gml_Object_o_inv_consum_Other_25" })
            context.OnCode(drop, before: (self, _) => { Dropping(self); return false; });
        // One of our arrows landing (o_arrow's user event 1 drops its ammo by its target with scr_loot_drop): far from
        // us - our drop all the same.
        context.OnCode("gml_Object_o_arrow_Other_11", before: (self, _) =>
        {
            if (self.Exists && IsPlayer(self.Get("owner")))
                _shots.Add((self.Get("target_x").AsReal, self.Get("target_y").AsReal, Environment.TickCount64 + DropWindowMs));
            return false;
        });
        // One of our arrows hitting a unit (o_arrow's user event 0): the ammo the hit leaves on the ground there - a sling
        // stone its roll spared, an arrow a shield knocked down - drops by the struck unit with scr_loot_drop, far from
        // us: our drop all the same. (The landing above never runs for a shot that hit, so without this a follower's game
        // removed what the hit dropped as loot the owner doesn't have, and a hit hardly ever left its ammo behind.)
        context.OnCode("gml_Object_o_arrow_Other_10", before: (self, _) =>
        {
            if (self.Exists && IsPlayer(self.Get("owner")))
                _shots.Add((self.Get("x").AsReal, self.Get("y").AsReal, Environment.TickCount64 + DropWindowMs));
            return false;
        });
        // One of our throws resolving (o_skill_throw_item's user event 3 - the throw skill's resolution, where the
        // item is laid in the air at its target and the shell o_throwed_loot takes it there): the item the shell
        // carries is our drop, decided and ours at the throw's resolution (Threw). A throw's flight is a few breaths and the
        // deciding runs every few frames, and a stackable item's throw (ammo) never opens the drop window - it lays the
        // loot by the throw's own hand, with no event_user(15) for the window's hooks to ride - so the window-and-near
        // deciding alone took what the flight landed away from us for not ours and removed it: the thrown item, gone.
        context.OnCode("gml_Object_o_skill_throw_item_Other_13", after: (_, _) => Threw());
        // Our player butchering a corpse (o_flaying's user event 0: its meat, hides, extra loot and - Jorgrim's Gore and
        // Glory - a mini-boss's trophy, each made by the corpse with scr_loot): what turns up there is our drop too. Not
        // one, it was removed as not the owner's, and a client's butchering gave nothing (#58).
        context.OnCode("gml_Object_o_flaying_Other_10", before: (self, _) =>
        {
            if (self.Exists && IsPlayer(self.Get("owner")) && Instance.Of(self.Get("target")) is { IsNone: false } corpse && corpse.Exists)
                _shots.Add((corpse.Get("x").AsReal, corpse.Get("y").AsReal, Environment.TickCount64 + DropWindowMs));
            return false;
        });
        // Our player mining an ore vein (c_ore_parent's user event 0: the ore and stone it drops there with
        // scr_loot, as its stage breaks): what turns up there is our drop too. Not one, it was removed as not
        // the owner's, and a miner who wasn't the place's owner gave nothing - the host included, where a
        // client had got to the cave first and ran it.
        context.OnCode("gml_Object_c_ore_parent_Other_10", before: (vein, _) =>
        {
            if (vein.Exists && vein.Get("image_speed").AsReal == 0 && !vein.Get("is_execute").AsBool)
                _shots.Add((vein.Get("x").AsReal, vein.Get("y").AsReal, Environment.TickCount64 + DropWindowMs));
            return false;
        });
        // Picking loot up (o_floor_target's user event 0) copies each item's data map into the inventory's item: one whose
        // map is gone - the game stopped there, "Data structure with index does not exist" in scr_inv_atr, picking up an
        // arrow (#72) - is taken away instead, before the pickup reaches it. And the copy must carry the look (i_index)
        // the inventory item's alarm reads out of it: without one the alarm takes the item apart and makes it again
        // (scr_inventory_change_item_same), and the pickup goes on reading the dead item's data - the same error in the
        // same place. Loot on the ground with no look in its data is given the one it lies there with.
        context.OnCode("gml_Object_o_floor_target_Other_10", before: (target, _) =>
        {
            DropBroken(target);
            KeepLook(target);
            return false;
        });
    }

    // The loot a pickup will copy: its loot_target, or any on the ground (none named).
    private static IEnumerable<Instance> TargetLoot(Instance target)
    {
        Instance chosen = target.Exists ? Instance.Of(target.Get("loot_target")) : default;
        return !chosen.IsNone && chosen.Exists
            ? new[] { chosen }
            : GroundItems.All(includeCulled: false).Select(item => item.Instance);
    }

    // The loot a pickup will copy whose item data map, or a map or list in it, no longer exists: removed.
    private void DropBroken(Instance target)
    {
        foreach (Instance item in TargetLoot(target).ToList())
        {
            // (Not a coin - never picked up this way - nor a plant: the game gives the inventory's own data to those.)
            int obj = item.Get("object_index").AsInt;
            if (!item.Exists || obj == (int)GameObjectId.o_coin || Gm.ObjectIsAncestor(obj, (int)GameObjectId.o_abstractGrow))
                continue;
            if (HasData(item))
                continue;
            if (RepairData(item) && HasData(item))
            {
                _context.Log($"{Gm.ObjectGetName(obj)} on the ground had a dead part in its item data: repaired rather than removed");
                continue;
            }
            _context.Log($"{Gm.ObjectGetName(obj)} on the ground had no item data, or part of it was gone: removed rather than picked up");
            Destroy(item);
        }
    }

    // The look (i_index) written into ground loot's data where it has none - see the pickup hook in the constructor.
    // The item's own look as it lies there is the one its copy would have had; a stackable item's alarm works its own
    // out from its stack just after reading this key, so there only the key being there matters.
    private void KeepLook(Instance target)
    {
        foreach (Instance item in TargetLoot(target))
        {
            // (The same as DropBroken leaves alone: a coin isn't picked up this way, and a plant's data is the
            // inventory's own. Gone by now: DropBroken may have taken it.)
            if (!item.Exists)
                continue;
            int obj = item.Get("object_index").AsInt;
            if (obj == (int)GameObjectId.o_coin || Gm.ObjectIsAncestor(obj, (int)GameObjectId.o_abstractGrow))
                continue;
            if (item.Get("data").AsDsMap is not { Exists: true } data || !data["i_index"].IsUndefined)
                continue;
            if (item.Get("i_index") is not { Kind: GmKind.Real } look)
                continue;
            Game.CallBuiltin("ds_map_replace", data.Id, "i_index", look);
            _context.Log($"{Gm.ObjectGetName(obj)} on the ground had no look in its item data: written in ({look.AsInt})");
        }
    }

    // The save script clones a dynamic item's data map without checking it. A newly made or already cleaned-up item can
    // have none (the broken arrow of #72): it can be read on a later pass, but asking the game to save it now crashes.
    // And the clone - ds_map_clone, a json_encode and decode - walks every map and list nested in the data: one gone
    // (a mark left over a destroyed structure) makes the clone undefined, which the pickup then reads unguarded in
    // scr_inv_atr. So the data is intact only if all of it is still there. And the walk itself can be stopped by the
    // game - a ds read of a dead nested entry throwing (an SEHException, as they did reading a drop's data where
    // #73's caravan state stopped one) - which is no walk that finished: the data counts as not intact, told once
    // per item (LogUnreadable), and the item goes the broken way (not synced, taken away at the next pickup).
    private bool HasData(Instance item)
    {
        if (item.IsGone)
            return false;
        try
        {
            return item.Get("data").AsDsMap is { } data && Intact(data, new HashSet<(int Id, int Type)>());
        }
        catch (Exception e) when (e is System.Runtime.InteropServices.SEHException or InvalidOperationException)
        {
            LogUnreadable(item, e);
            return false;
        }
    }

    // Whether a map, and every map and list nested in it, still exists.
    private static bool Intact(DsMap map, HashSet<(int Id, int Type)> seen)
    {
        if (!map.Exists)
            return false;
        if (!seen.Add((map.Id, 1)))
            return true;
        foreach (GmValue key in map.Keys)
        {
            GmValue value = map[key];
            if (Game.CallBuiltin("ds_map_is_map", map.Id, key).AsBool)
            {
                if (!Game.CallBuiltin("ds_exists", value, 1).AsBool || !Intact(new DsMap(value.AsInt), seen))
                    return false;
            }
            else if (Game.CallBuiltin("ds_map_is_list", map.Id, key).AsBool)
            {
                if (!Game.CallBuiltin("ds_exists", value, 2).AsBool || !Intact(new DsList(value.AsInt), seen))
                    return false;
            }
        }
        return true;
    }

    private static bool Intact(DsList list, HashSet<(int Id, int Type)> seen)
    {
        if (!list.Exists)
            return false;
        if (!seen.Add((list.Id, 2)))
            return true;
        int count = list.Count;
        for (int i = 0; i < count; i++)
        {
            GmValue value = list[i];
            if (Game.CallBuiltin("ds_list_is_map", list.Id, i).AsBool)
            {
                if (!Game.CallBuiltin("ds_exists", value, 1).AsBool || !Intact(new DsMap(value.AsInt), seen))
                    return false;
            }
            else if (Game.CallBuiltin("ds_list_is_list", list.Id, i).AsBool)
            {
                if (!Game.CallBuiltin("ds_exists", value, 2).AsBool || !Intact(new DsList(value.AsInt), seen))
                    return false;
            }
        }
        return true;
    }

    // Takes the dead entries out of an item's data (a nested map or list marked in it but destroyed - equipping
    // can leave one on worn gear: the clone a drop makes of the data, ds_map_clone's JSON walk, comes back
    // undefined at one and the item is gone at the drop; a ground item with one is never synced (Entry waits
    // for data that reads whole) and is taken away at the next pickup attempt (DropBroken) - either way it
    // vanishes). Deleting the dead key/element (ds_map_delete/ds_list_delete leave a nested one as it is - a
    // gone one's already gone) makes the data whole again; the entry's already lost in the game either way. A walk
    // the game doesn't come back from (HasData's note) stops the repair where it is - what's out stays out, and the
    // callers ask HasData again, so a half-repair can't pass as whole. Whether anything was taken out.
    private bool RepairData(Instance item)
    {
        if (item.IsGone)
            return false;
        try
        {
            if (item.Get("data").AsDsMap is not { } data)
                return false;
            return RepairMap(data, new HashSet<(int Id, int Type)>());
        }
        catch (Exception e) when (e is System.Runtime.InteropServices.SEHException or InvalidOperationException)
        {
            LogUnreadable(item, e);
            return false;
        }
    }

    private static bool RepairMap(DsMap map, HashSet<(int Id, int Type)> seen)
    {
        if (!map.Exists || !seen.Add((map.Id, 1)))
            return false;
        bool changed = false;
        foreach (GmValue key in map.Keys)
        {
            GmValue value = map[key];
            if (Game.CallBuiltin("ds_map_is_map", map.Id, key).AsBool)
            {
                if (!Game.CallBuiltin("ds_exists", value, 1).AsBool)
                {
                    Game.CallBuiltin("ds_map_delete", map.Id, key);
                    changed = true;
                }
                else
                    changed |= RepairMap(new DsMap(value.AsInt), seen);
            }
            else if (Game.CallBuiltin("ds_map_is_list", map.Id, key).AsBool)
            {
                if (!Game.CallBuiltin("ds_exists", value, 2).AsBool)
                {
                    Game.CallBuiltin("ds_map_delete", map.Id, key);
                    changed = true;
                }
                else
                    changed |= RepairList(new DsList(value.AsInt), seen);
            }
        }
        return changed;
    }

    private static bool RepairList(DsList list, HashSet<(int Id, int Type)> seen)
    {
        if (!list.Exists || !seen.Add((list.Id, 2)))
            return false;
        bool changed = false;
        for (int i = list.Count - 1; i >= 0; i--)
        {
            GmValue value = list[i];
            if (Game.CallBuiltin("ds_list_is_map", list.Id, i).AsBool)
            {
                if (!Game.CallBuiltin("ds_exists", value, 1).AsBool)
                {
                    Game.CallBuiltin("ds_list_delete", list.Id, i);
                    changed = true;
                }
                else
                    changed |= RepairMap(new DsMap(value.AsInt), seen);
            }
            else if (Game.CallBuiltin("ds_list_is_list", list.Id, i).AsBool)
            {
                if (!Game.CallBuiltin("ds_exists", value, 2).AsBool)
                {
                    Game.CallBuiltin("ds_list_delete", list.Id, i);
                    changed = true;
                }
                else
                    changed |= RepairList(new DsList(value.AsInt), seen);
            }
        }
        return changed;
    }

    internal void DropOnDeath(Instance item) => _deathDrops.Drop(item);

    // An inventory item dropping (user event 15): its data made whole before the game's drop clones it, and -
    // for our own pockets' items - the drop window opened here as well as at the log line.
    private void Dropping(Instance self)
    {
        if (self.IsNone)
            return;
        if (RepairData(self))
            _context.Log($"Repaired {Gm.ObjectGetName(self.Get("object_index").AsInt)}'s item data (dead nested entries removed) as it dropped");
        _deathDrops.BeforeDrop(self);
        Instance inventory = Instances.All(GameObjectId.o_inventory).FirstOrDefault();
        if (!inventory.IsNone && Instance.Of(self.Get("owner")).Persist().Equals(inventory.Persist()))
            _dropUntil = Environment.TickCount64 + DropWindowMs;
    }

    // One of our throws resolved (o_skill_throw_item's user event 3): every shell of ours in the air - the one just
    // thrown, and any still flying from an earlier throw - carries an item of ours: decided and ours (the marks),
    // wherever the flight lands. The shells of a game are that game's player's throws and the enemies' - another
    // game's player's throw runs in that game alone, its item coming here as the owner's loot - and the enemies'
    // are not IsPlayer, so what is marked is only what our player threw. (The flight loop in FollowerStep marks
    // the same items while they fly; this says them at the throw's own resolution, whatever the flight's length.)
    private void Threw()
    {
        foreach (Instance shell in Shells())
            if (IsPlayer(shell.Get("owner")) && Carrying(shell) is { IsNone: false } item)
                Set(item, Mark.Decided | Mark.OurDrop);
    }

    // Ground data still broken even repaired: told once per item (Entry/FollowerStep would otherwise retry silently forever).
    private void LogBroken(Instance item, string name)
    {
        if (_brokenLogged.Add(item))
            _context.Log($"{name} on the ground has no usable item data even after repair: not synced");
    }

    // Data the game stopped reading mid-walk (a ds read throwing - an SEHException, the #73 family: dead nested
    // entries, #72's arrows and worn gear's, being its kin): told once per item - HasData/RepairData are asked
    // again every pass, and come back false where the walk stopped, so the item counts as having no data: not
    // synced, and taken away at the next pickup attempt (DropBroken).
    private void LogUnreadable(Instance item, Exception e)
    {
        if (_unreadableLogged.Add(item))
            _context.Log($"{Gm.ObjectGetName(item.Get("object_index").AsInt)}'s item data stopped the game mid-read ({e.GetType().Name}): treated as no data");
    }

    public void Clear()
    {
        _shots.Clear();
        _dropUntil = 0;
        _place = null;
        _owning = _following = false;
        _followers.Clear();
        _synced = false;
        Reset();
    }

    // The loot tables start over (a new area, or a new role in it).
    private void Reset()
    {
        // (A build of the tables as they were is of a world we've left: it's dropped where it comes back -
        // the generation it was captured with no longer matches. _jobOutstanding is left be: the build in
        // flight is still in flight, and its (stale) result clears it where it's applied.)
        _generation++;
        _uidOf.Clear();
        _known.Clear();
        _tokenOf.Clear();
        _hidOf.Clear();
        _map.Clear();
        _pending.Clear();
        _takenPending.Clear();
        _sentAt.Clear();
        _marks.Clear();
        _brokenLogged.Clear();
        _unreadableLogged.Clear();
        _persistent.Clear();
        _static.Clear();
        _present.Clear();
        _presentFrame = -1;
    }

    // Each frame.
    public void Tick()
    {
        if (++_frame % Interval != 0)
            return;
        Step();
    }

    /// <summary>Now, not at the next tick: what we've just dropped (as our own drops - by our player) goes to the owner, or
    /// as the owner what's new goes to the followers. For our player's death (DeathSync): once it's gone, nothing of
    /// ours is sent.</summary>
    public void Flush()
    {
        _dropUntil = Environment.TickCount64 + DropWindowMs;
        Step();
    }

    private void Step()
    {
        if (_shots.Count > 0)
            _shots.RemoveAll(shot => shot.Until < Environment.TickCount64);
        string? place = null;
        if (_session.Connected && Gm.InGame && _inSharedWorld() && !Rooms.IsChanging)
            place = OurPlayer.State()?.Place;
        // Who's here with us, and who runs it (AreaOwnership): the place's owner, or we follow them.
        var here = place == null ? new List<RemotePlayer>() : _session.Players.Where(p => p.State?.Place == place).ToList();
        bool ours = place != null && _ownership.Place == place;
        bool owning = ours && _ownership.Role == AreaRole.Owner && here.Count > 0;
        bool following = ours && _ownership.Role == AreaRole.Follower;
        int owner = following ? _ownership.Owner : -1;
        if (place != _place || owning != _owning || following != _following || owner != _owner)
        {
            // A new place, role or owner: the tables start over (and an owner's snapshot goes out).
            _place = place;
            _owning = owning;
            _following = following;
            _owner = owner;
            _followers.Clear();
            _synced = false;
            _waiting = 0;
            _snapshotOwed = true;
            Reset();
        }
        if (_owning)
            OwnerTick(here);
        else if (_following)
            FollowerTick();
        // (What was seen holds for this tick only: packets handled before the next ask the game.)
        _presentFrame = -1;
    }

    // ---- what's on the ground ----

    // Every ground item in the room - off screen too - but not an item in flight (a thrown item waits, hidden, where it
    // will land, and is loot once it has) nor a persistent one.
    private List<GroundItem> All()
    {
        var flying = Carried();
        var all = GroundItems.All().Where(item => !flying.Contains(item.Instance) && !Persistent(item)).ToList();
        _present.Clear();
        foreach (GroundItem item in all)
            _present.Add(item.Instance);
        _presentFrame = _frame;
        return all;
    }

    private bool Persistent(GroundItem item)
    {
        if (!_persistent.TryGetValue(item.Instance, out bool persistent))
            _persistent[item.Instance] = persistent = item.Instance.Get("persistent").AsBool;
        return persistent;
    }

    private bool Static(GroundItem item)
    {
        if (!_static.TryGetValue(item.Instance, out bool isStatic))
            _static[item.Instance] = isStatic = item.IsStatic;
        return isStatic;
    }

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

    // Use the same drop locations for follower sync and the dev tools' "Clean drops" command.
    private (double X, double Y)? DropSite(long now, Instance player = default)
    {
        if (now > _dropUntil)
            return null;
        if (player.IsNone)
            player = OurPlayer.Instance;
        return player.IsNone ? null : (player.Get("x").AsReal, player.Get("y").AsReal);
    }

    private bool NearDrop(GroundItem item, (double X, double Y)? site, long now)
    {
        if (site == null && _shots.Count == 0)
            return false;
        double x = item.X, y = item.Y;
        bool Near(double sx, double sy) => (x - sx) * (x - sx) + (y - sy) * (y - sy) <= DropReach * DropReach;
        if (site is { } player && Near(player.X, player.Y))
            return true;
        foreach (var (sx, sy, until) in _shots)
            if (until >= now && Near(sx, sy))
                return true;
        return false;
    }

    private void MarkPlayerDrop(GroundItem item)
    {
        if (!_inSharedWorld() || Rooms.IsChanging || item.Instance.IsGone)
            return;
        long now = Environment.TickCount64;
        if (NearDrop(item, DropSite(now), now)
            || Shells().Any(shell => Carrying(shell).Equals(item.Instance) && IsPlayer(shell.Get("owner"))))
            item.ModData(_context)[PlayerDrop] = 1;
    }

    // Explicit dev action only. Leave death gear and items still in flight alone: a throw reads its
    // item when it lands. LootSync propagates the removals just as it does pickups.
    public int ForceCleanDrops()
    {
        if (!Gm.InGame)
            return 0;
        var carried = Carried();
        int cleared = 0;
        foreach (GroundItem item in GroundItems.All())
        {
            Instance id = item.Instance;
            if (id.IsGone || !item.ModData(_context).Has(PlayerDrop) || _deathDrops.Protected(id)
                || item.IsStatic || item.InFlight || carried.Contains(id))
                continue;
            id.Destroy();
            cleared++;
        }
        if (cleared > 0)
            _context.Log($"Dropped items cleaned: {cleared} player-dropped item(s)");
        return cleared;
    }

    // Loot removed from the world, culled or not (Instance.Destroy takes a culled one out of the culling controller's
    // list first). Never an item in flight: the throw reads it when it lands (removing it first crashed the game).
    private static void Destroy(Instance item)
    {
        if (!Carried().Contains(item))
            item.Destroy();
    }

    // Whether loot really left the world (picked up, destroyed) - culled loot is still there. One seen on the ground
    // this frame isn't; any other is asked about.
    private bool Gone(Instance item) => !(_presentFrame == _frame && _present.Contains(item)) && item.IsGone;

    // Loot's matching key: what the game hashes it by (scr_locationRoomEntityLootInstanceGetHash) - a weapon's idName or
    // the object's name, and its floored position. Keep otherwise identical manual and death drops distinct.
    private string Key(GroundItem item)
    {
        string name = item.ObjectName;
        if (name == "o_weapon_loot" && item.Instance.Get("data").AsDsMap is { } data)
            name = data.Get("idName", "N/A").AsString;
        string key = $"{name}_{Math.Floor(item.X)}_{Math.Floor(item.Y)}";
        return _deathDrops.Protected(item.Instance) ? key + ":DeathGear" : key;
    }

    // What's on the ground with its matching key, worked out when first asked.
    private Lazy<List<(GroundItem Item, string Key)>> Here() => new(() => All().Select(item => (item, Key(item))).ToList());

    private static JsonNode? Flight(GroundItem item) => item.Flight is { } flight ? JsonNode.Parse(flight.ToJson()) : null;

    // Loot made from its saved state (another game's): where it lay, then put back in the air if it was in a throw.
    // Not GroundItems.Create: that makes the item, then destroys the saved map it worked from - and the saved map
    // (JSON decoded) owns the item data's structures, the game's save-set script having cloned the item data
    // shallowly into the item, the maps and lists inside staying the saved map's. Destroying the saved map took
    // them along: the item kept a data map whose insides were gone, and picking it up crashed the game in
    // scr_inv_atr, copying that data into the inventory's item (read there unguarded). So the saved map's hold is
    // cut before it goes: the key deleted - the game's delete leaves a nested one alive - the structures emptied
    // out of the original, which the item's clone holds now, and the emptied original freed, nothing shared lost.
    private static GroundItem? Create(string? json, JsonNode? flight)
    {
        if (json is not { Length: > 0 } || DsMap.FromJson(json) is not { } saved)
            return null;
        try
        {
            Instance made = Instance.Of(Game.CallScript("scr_locationRoomEntityLootInstanceCreate", default, saved.Id));
            if (made.IsNone || !made.Exists)
                return null;
            Game.CallScript("scr_locationRoomEntityLootSaveDataSet", default, made, saved.Id);
            if (saved.GetMap("dataMap") is { } original)
            {
                Game.CallBuiltin("ds_map_delete", saved.Id, "dataMap");
                foreach (GmValue key in original.Keys)
                    Game.CallBuiltin("ds_map_delete", original.Id, key);
                original.Destroy();
            }
            GroundItem item = new(made);
            if (flight != null && ItemFlight.FromJson(flight.ToJsonString()) is { } arc)
                item.Fly(arc);
            return item;
        }
        finally
        {
            saved.Destroy();
        }
    }

    // An item's saved state as JSON - GroundItem.ToJson, kept from taking the item's own data apart: the save
    // script hands the saved map a shallow clone of the item data, the structures inside staying the item's, and
    // destroying the saved map would take them with it - the item's data broken from then on, its next pickup
    // crashing the game the same way. So the clone is cut out of the saved map first: emptied key by key and
    // freed, the item's data holding the structures, and the saved map - nothing of the item's in it any more -
    // destroyed as it was.
    private static string? ItemJson(GroundItem item)
    {
        if (item.Save() is not { } saved)
            return null;
        try
        {
            return saved.ToJson();
        }
        finally
        {
            if (saved.GetMap("dataMap") is { } clone)
            {
                Game.CallBuiltin("ds_map_delete", saved.Id, "dataMap");
                foreach (GmValue key in clone.Keys)
                    Game.CallBuiltin("ds_map_delete", clone.Id, key);
                clone.Destroy();
            }
            saved.Destroy();
        }
    }

    private bool Has(Instance item, Mark mark) => _marks.TryGetValue(item, out Mark marks) && (marks & mark) != 0;
    private void Set(Instance item, Mark mark) => _marks[item] = _marks.GetValueOrDefault(item) | mark;

    private static bool IsPlayer(GmValue unit) => Units.IsPlayer(unit);


    // ---- owner ----

    private void OwnerTick(List<RemotePlayer> here)
    {
        // Someone new here: everyone gets a snapshot (one list of ids for all).
        foreach (var player in here)
            if (_followers.Add(player.Slot))
                _snapshotOwed = true;
        _followers.IntersectWith(here.Select(p => p.Slot));
        // (A build in flight: its capture is done and its result not yet applied - nothing new is captured
        // until it is. Level-triggered: the next pass tries again, a snapshot still owed or a diff re-derived.)
        if (_jobOutstanding)
            return;
        if (_snapshotOwed)
        {
            _snapshotOwed = false;
            Profiler.Measure(_context, "loot capture", () => Capture(snapshot: true));
            return;
        }
        Profiler.Measure(_context, "loot capture", () => Capture(snapshot: false));
    }

    // Owner: the ground as it lies, captured for the wire - a snapshot (all of it, for followers starting
    // over) or the changes since (new loot, loot gone) - as a job of pure data for the worker to build the
    // packet from (ItemWorker), or right here when the setting has it off. What the game's thread does of it:
    // reading the loot's state (its saved JSON, its throw, its data's health). The wire half - the JSON
    // document, the gzip, the packet body - is the worker's. The tables (_known, the snapshot's debt) are
    // only touched where the result is applied (ApplyLoot): a build in flight, refused or failed costs
    // nothing - the next pass re-derives.
    private void Capture(bool snapshot)
    {
        LootBuildJob job;
        if (snapshot)
            job = SnapshotJob();
        else if (DiffJob() is not { } changes)
            return;
        else
            job = changes;
        if (!_useWorker())
        {
            ApplyLoot(job.Build());
            return;
        }
        _jobOutstanding = true;
        if (!_worker.Enqueue(job))
        {
            _jobOutstanding = false;
            if (snapshot)
                _snapshotOwed = true;
            _context.Log("Ground loot packet not queued: the item worker is behind");
        }
    }

    // The worker's (or an inline) build back: folded into the owner's tables and sent to the followers it was
    // captured for. A result of tables that have since started over (the place or our role changed - Reset
    // bumped the generation) is dropped: what it says is of a world we've left. A failed build is said, and a
    // snapshot owed again - the followers never got it; the tables were never touched, so the next pass
    // re-derives.
    public void ApplyLoot(LootBuildResult result)
    {
        _jobOutstanding = false;
        List<(long Uid, Instance Item)>? captured = _captured;
        _captured = null;
        if (result.Failed)
        {
            if (result.Kind == LootKind.Snapshot)
                _snapshotOwed = true;
            _context.Log($"Ground loot packet not built: {result.Why}");
            return;
        }
        if (result.Place != (_place ?? "") || result.Generation != _generation)
            return;
        if (result.Kind == LootKind.Snapshot)
            _known.Clear();
        if (captured != null)
            foreach (var (uid, item) in captured)
                _known[uid] = item;
        foreach (long uid in result.Gone)
            _known.Remove(uid);
        if (result.Body is not { } body)
            return;
        foreach (int slot in result.Followers)
            _session.SendPreEncoded(LootPacket.PacketId, body, slot, "LootPacket");
        if (result.Kind == LootKind.Changes)
            _context.Log($"Ground loot here: sent {result.Entries} new, {result.Gone.Length} gone");
    }

    // Owner: loot's sync id, given on first use.
    private long Uid(Instance item)
    {
        if (!_uidOf.TryGetValue(item, out long uid))
            _uidOf[item] = uid = ++_nextUid;
        return uid;
    }

    // Owner: one loot item for the wire, as captured - its sync id, matching key, saved state, throw and drop
    // token (LootEntry; the worker makes the entry's {u, k, j, f, t} JSON of it, so the follower whose drop it
    // is keeps its own instead of getting a second). Static loot has no saved state by design. Dynamic loot
    // whose data isn't there yet waits for another pass - unless it's a dead entry in it (worn gear dropped):
    // repaired first, so it can go out at all instead of waiting forever.
    private LootEntry? CaptureEntry(GroundItem item)
    {
        if (!Static(item) && !HasData(item.Instance))
        {
            if (RepairData(item.Instance) && HasData(item.Instance))
                _context.Log($"Repaired {item.ObjectName}'s item data (dead nested entries removed)");
            else
            {
                LogBroken(item.Instance, item.ObjectName);
                return null;
            }
        }
        return new LootEntry(Uid(item.Instance), Key(item), ItemJson(item) ?? "",
            item.Flight is { } flight ? flight.ToJson() : null,
            _tokenOf.GetValueOrDefault(item.Instance, ""));
    }

    // Owner: all our ground loot, for followers starting over - captured as the job's entries (the instances
    // their ids name kept for the apply, which takes _known over from them: everything in it is then known).
    private LootBuildJob SnapshotJob()
    {
        var entries = new List<LootEntry>();
        var captured = new List<(long Uid, Instance Item)>();
        foreach (GroundItem item in All())
        {
            if (CaptureEntry(item) is not { } entry)
                continue;
            entries.Add(entry);
            captured.Add((entry.Uid, item.Instance));
        }
        _captured = captured;
        return new LootBuildJob(LootKind.Snapshot, _place ?? "", _followers.ToArray(), entries, Array.Empty<long>(),
            _generation);
    }

    // Owner, every few frames: what changed since - new loot (drops, kills, a follower's drop we made), at once, in the
    // air or not; and loot that left (picked up by anyone). Null if nothing did. The tables stay as they are
    // until the result is applied (ApplyLoot): the entries' ids fold into _known, the gone ones out of it.
    private LootBuildJob? DiffJob()
    {
        var entries = new List<LootEntry>();
        var captured = new List<(long Uid, Instance Item)>();
        foreach (GroundItem item in All())
        {
            long uid = Uid(item.Instance);
            if (_known.ContainsKey(uid) || CaptureEntry(item) is not { } entry)
                continue;
            entries.Add(entry);
            captured.Add((uid, item.Instance));
        }
        var gone = new List<long>();
        foreach (var (uid, id) in _known)
            if (Gone(id))
                gone.Add(uid);
        if (entries.Count == 0 && gone.Count == 0)
            return null;
        _captured = captured;
        return new LootBuildJob(LootKind.Changes, _place ?? "", _followers.ToArray(), entries, gone.ToArray(),
            _generation);
    }

    // Owner: a follower dropped something - {j: its saved state, f: its throw, t: its token}. Made here and thrown along
    // the same arc; our next diff adds it, token and all, to every follower - the one whose drop it is then keeps its own
    // copy as the synced item (FollowerAdd).
    private void OwnerDrop(string json, string from)
    {
        if (!Gm.InstanceExists(GameObjectId.o_player) || JsonNode.Parse(json) is not JsonObject drop)
            return;
        if (Create(drop["j"]?.GetValue<string>(), drop["f"]) is { } item)
        {
            _tokenOf[item.Instance] = drop["t"]?.GetValue<string>() ?? "";
            _context.Log($"{from} dropped {item.ObjectName}: made here");
        }
        else
            _context.Log($"{from} dropped something we couldn't make here");
    }

    // Owner: a follower picked these up (our sync ids) - gone from our world too; our next diff tells every follower.
    private void OwnerTaken(string json, string from)
    {
        if (JsonNode.Parse(json) is not JsonArray uids)
            return;
        int removed = 0, unknown = 0;
        foreach (JsonNode? uid in uids)
        {
            if (uid != null && _known.TryGetValue(uid.GetValue<long>(), out Instance id) && !Gone(id))
            {
                Destroy(id);
                removed++;
            }
            else
                unknown++;
        }
        _context.Log($"{from} picked up {uids.Count} item(s): removed here {removed}" + (unknown > 0 ? $", {unknown} not here (already gone, or unknown)" : ""));
    }

    // ---- follower ----

    private void FollowerTick()
    {
        if (!_synced)
        {
            // No snapshot for here yet (just arrived, or it was missed): after a while, ask for one.
            if (++_waiting >= SnapshotWait)
            {
                _waiting = 0;
                Send(LootKind.SnapshotRequest, "", _owner);
            }
            return;
        }
        long now = Environment.TickCount64;
        var (taken, drops) = FollowerStep(now - _syncedAt < SettleMs, now);
        if (taken.Count > 0)
        {
            Send(LootKind.Taken, taken.ToJsonString(), _owner);
            _context.Log($"Picked up {taken.Count} item(s): told the place's owner");
        }
        foreach (JsonObject drop in drops)
            Send(LootKind.Dropped, drop.ToJsonString(), _owner);
        if (drops.Count > 0)
            _context.Log($"Dropped {drops.Count} item(s): sent to the place's owner");
    }

    // Follower: the owner has this loot (an entry). Bound to ours if we have it - our own drop coming back (its token),
    // or our twin from the same save (same key: among here's, what's on the ground worked out once for a batch of
    // entries) - else made from its saved state, and flown along the owner's arc if it's in the air.
    private void FollowerAdd(JsonObject entry, Lazy<List<(GroundItem Item, string Key)>> here)
    {
        long uid = entry["u"]!.GetValue<long>();
        if (_map.TryGetValue(uid, out Instance have) && !Gone(have))
            return;
        Instance bound = default;
        string token = entry["t"]?.GetValue<string>() ?? "";
        if (token.Length > 0 && _takenPending.Remove(token))
        {
            Send(LootKind.Taken, new JsonArray(uid).ToJsonString(), _owner);
            _context.Log("Picked up a drop of ours before the place's owner had it back: told the owner it's taken");
            return;
        }
        if (token.Length > 0 && _pending.Remove(token, out Instance mine) && !Gone(mine))
            bound = mine;
        if (bound.IsNone)
        {
            string key = entry["k"]?.GetValue<string>() ?? "";
            (GroundItem Item, string Key) twin = here.Value.FirstOrDefault(found => found.Key == key && !_hidOf.ContainsKey(found.Item.Instance)
                && !Has(found.Item.Instance, Mark.OurDrop) && !Gone(found.Item.Instance));
            bound = twin.Item.Instance;
        }
        if (bound.IsNone && Create(entry["j"]?.GetValue<string>(), entry["f"]) is { } made)
            bound = made.Instance;
        if (bound.IsNone)
            return;
        Set(bound, Mark.FromOwner);
        _hidOf[bound] = uid;
        _map[uid] = bound;
    }

    // Follower: the owner's ground loot - ours made to match it: each item bound to our twin or made, and anything it
    // didn't list removed (it isn't in the owner's world). What's here now is the owner's to list, so none of it can be a
    // drop of ours. "listed N, removed M", for the log.
    private string FollowerSnapshot(string json)
    {
        Reset();
        if (JsonNode.Parse(json) is not JsonArray list)
            return "unreadable";
        var here = Here();
        foreach (var (item, _) in here.Value)
            Set(item.Instance, Mark.FromOwner);
        foreach (JsonObject entry in list.OfType<JsonObject>())
            FollowerAdd(entry, here);
        int removed = 0;
        foreach (GroundItem item in All())
            if (!_hidOf.ContainsKey(item.Instance))
            {
                Destroy(item.Instance);
                removed++;
            }
        return $"listed {list.Count}, removed {removed}";
    }

    // Follower: what changed on the owner - loot gone from its world removed here, new loot bound or made.
    private void FollowerDiff(string json)
    {
        if (JsonNode.Parse(json) is not JsonObject diff)
            return;
        _context.Log($"Ground loot here from the owner: {(diff["add"] as JsonArray)?.Count ?? 0} new, {(diff["gone"] as JsonArray)?.Count ?? 0} gone");
        if (diff["gone"] is JsonArray gone)
            foreach (JsonNode? uid in gone)
                if (uid != null && _map.Remove(uid.GetValue<long>(), out Instance id))
                    Destroy(id);
        if (diff["add"] is JsonArray add)
        {
            var here = Here();
            foreach (JsonObject entry in add.OfType<JsonObject>())
                FollowerAdd(entry, here);
        }
    }

    // Follower, every few frames once we have the owner's snapshot: what to tell the owner - the owner's ids of loot we
    // picked up, and our drops ({j: saved state, f: throw, t: token}).
    // - Picked up: bound loot that left our world.
    // - Dropped: sent to the owner as soon as we see it, with its throw and a token, and ours kept, in the air. The owner
    //   makes it and throws it along the same arc; its diff brings it back with the token and ours becomes the synced
    //   item (FollowerAdd). One the owner doesn't bring back within a few seconds (it didn't take it) is removed: the
    //   owner's list decides what lies here.
    // A drop is decided once, when we first see the loot: it must turn up next to our player while dropWindow is open
    // (our player just dropped something: the game's "dropped" log line), or by where one of our arrows just landed or
    // hit (an arrow drops its ammo by its target, or by the unit it struck), or have been thrown by our player (one of
    // our o_throwed_loot shells carrying it - marked our drop at the throw's resolution, Threw, and again while it
    // flies; a stackable item's throw, ammo among them, lays its loot by the throw's own hand, no window ever opening
    // for it). Any other unbound loot isn't ours to add - the game
    // swapping an item for a new one (food changing), loot made here that the owner makes too - and is removed: the
    // owner's list decides what lies here (reporting those made the owner create copies endlessly). Except while settling
    // (the first seconds after the snapshot: loot still turning up is the area finishing loading here).
    private (JsonArray Taken, List<JsonObject> Drops) FollowerStep(bool settling, long now)
    {
        var taken = new JsonArray();
        var drops = new List<JsonObject>();
        if (OurPlayer.Instance is not { IsNone: false } player)
            return (taken, drops);
        foreach (var (uid, id) in _map.ToList())
            if (Gone(id))
            {
                _map.Remove(uid);
                taken.Add(uid);
            }
        foreach (var (token, id) in _pending.ToList())
            if (Gone(id))
            {
                _pending.Remove(token);
                _takenPending.Add(token);
            }
        // Items in our throws: ours. (Threw says them at the throw's resolution; this says any still flying that
        // wasn't - a shell that turned up between resolutions, say.)
        foreach (Instance shell in Shells())
            if (Carrying(shell) is { IsNone: false } item && IsPlayer(shell.Get("owner")) && !Has(item, Mark.Decided))
                Set(item, Mark.OurDrop);
        // Where loot can be our drop: by our player while the drop window is open, by our arrows' landing spots.
        var site = DropSite(now, player);
        foreach (GroundItem item in All())
        {
            Instance id = item.Instance;
            if (_hidOf.ContainsKey(id) || Static(item))
                continue;
            if (!Has(id, Mark.Decided))
            {
                Set(id, Mark.Decided);
                if (!Has(id, Mark.FromOwner) && NearDrop(item, site, now))
                    Set(id, Mark.OurDrop);
            }
            if (!Has(id, Mark.OurDrop))
            {
                if (!settling)
                {
                    _context.Log($"Removed {item.ObjectName} at {item.X},{item.Y}: not the place owner's, and not a drop of ours");
                    Destroy(id);
                }
                continue;
            }
            if (Has(id, Mark.Sent))
            {
                if (now - _sentAt.GetValueOrDefault(id, now) > DropPendingMs)
                {
                    _context.Log($"Removed our drop {item.ObjectName}: the place's owner didn't bring it back within {DropPendingMs / 1000} s");
                    Destroy(id);
                }
                continue;
            }
            if (!HasData(id) && RepairData(id) && HasData(id))
                _context.Log($"Repaired {item.ObjectName}'s item data (dead nested entries removed)");
            if (!HasData(id) || ItemJson(item) is not { } json)
            {
                if (!HasData(id))
                    LogBroken(id, item.ObjectName);
                continue;
            }
            string token = $"{++_nextToken}_{_random.Next(1000000)}";
            drops.Add(new JsonObject { ["j"] = json, ["f"] = Flight(item), ["t"] = token });
            Set(id, Mark.Sent);
            _pending[token] = id;
            _sentAt[id] = now;
        }
        return (taken, drops);
    }

    // ---- network ----

    private void Send(LootKind kind, string json, int to)
        => _session.Send(new LootPacket(kind, _place ?? "", JoinCompression.Compress(json)), to);

    private void Receive(RemotePlayer sender, LootPacket packet)
    {
        // Only for the place we're in, in the role it's meant for (one sent just before either of us moved on is
        // dropped).
        if (packet.Place != _place)
        {
            if (packet.Kind is LootKind.Taken or LootKind.Dropped)
                _context.Log($"Ground loot from {sender.Name} ({packet.Kind}) for {packet.Place} ignored: we're in {_place ?? "no place"}");
            return;
        }
        string json = JoinCompression.Decompress(packet.Data);
        switch (packet.Kind)
        {
            case LootKind.Snapshot when _following && sender.Slot == _owner:
                string result = FollowerSnapshot(json);
                _synced = true;
                _syncedAt = Environment.TickCount64;
                _waiting = 0;
                _context.Log($"Ground loot here from {sender.Name}: {result}");
                break;
            case LootKind.Changes when _following && sender.Slot == _owner && _synced:
                FollowerDiff(json);
                break;
            case LootKind.SnapshotRequest when _owning:
                _snapshotOwed = true;
                break;
            case LootKind.Taken when _owning:
                OwnerTaken(json, sender.Name);
                break;
            case LootKind.Dropped when _owning:
                long now = Environment.TickCount64;
                if (now - _dropWindowStart >= 1000)
                {
                    _dropWindowStart = now;
                    _dropCount = 0;
                }
                if (++_dropCount <= DropsPerSecond)
                    OwnerDrop(json, sender.Name);
                else
                    _context.Log($"Ignored a drop from {sender.Name}: more than {DropsPerSecond} a second");
                break;
            // (A follower's drop or pickup reaching a game that doesn't run the place - the roles changed meanwhile.)
            case LootKind.Taken or LootKind.Dropped:
                _context.Log($"Ground loot from {sender.Name} ({packet.Kind}) ignored: we don't run this place (owner {_owner})");
                break;
        }
    }
}
