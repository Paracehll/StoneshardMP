using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.Join;
using StoneshardMP.Net;
using StoneshardMP.Net.Packets;

// The game scripts the shared world replaces or skips (the patcher makes them hookable).
[assembly: HookScript(nameof(Scripts.scr_globaltile_seed_validate))]
[assembly: HookScript(nameof(Scripts.scr_globaltile_set))]
[assembly: HookScript(nameof(Scripts.scr_locationTriggerRespawnBase))]
[assembly: HookScript(nameof(Scripts.scr_locationTriggerRespawnGrow))]
[assembly: HookScript(nameof(Scripts.scr_locationTriggerRespawnContainers))]
[assembly: HookScript(nameof(Scripts.scr_bed_get_state))]
[assembly: HookScript(nameof(Scripts.scr_globaltile_dungeon_set))]
[assembly: HookScript(nameof(Scripts.scr_globaltile_dungeon_set_map))]
[assembly: HookScript(nameof(Scripts.scr_globaltile_dungeon_set_list))]
[assembly: HookScript(nameof(Scripts.scr_dungeonFloorSeedGenerate))]
[assembly: HookScript(nameof(Scripts.scr_dungeonSpecialRoomInit))]
[assembly: HookScript(nameof(Scripts.scr_dungeonSetSettings))]
[assembly: HookScript(nameof(Scripts.scr_weatherEveryHourUpdate))]
[assembly: HookScript(nameof(Scripts.scr_weatherEveryMinuteUpdate))]
[assembly: HookScript(nameof(Scripts.scr_smokeEveryHourUpdate))]
[assembly: HookScript(nameof(Scripts.scr_smokeEveryMinuteUpdate))]

namespace StoneshardMP.Features.World;

// One world for everyone in it (legacy StoneshardMP's world sync):
// - Built alike: an area's layout seeds (first visit, respawn) and a dungeon's floors come from the world seed, not
//   randomize()/irandom, so every game in the same world builds the same area or dungeon (SharedWorld.TileSeedValidate,
//   SharedWorld.DungeonSeed). Always, solo too - an area a host builds before anyone joins is the one they'll find.
// - Kept alike: when a game saves a location it was running (leaving it: StoneForge's Locations.OnSaved), what's in it - what's
//   dead, taken, opened - goes to the others, who keep it as their own save of that location (SharedWorld.LocationStore). A
//   game following the place's owner as it leaves (AreaOwnership) doesn't: the owner's copy is the real one, and the owner
//   sends it when it leaves. The last one out sends theirs - whoever owned it at the end: an owner that left first
//   handed the place over (its units, released, are run by who stayed), so what they did after counts. A place
//   respawned as one of us enters it (the timestamps it was left with ran out - scr_locationTriggerRespawnBase/Grow/
//   Containers) sends its saved state as it is then - the flags the respawn reset, which decide what spawns afresh
//   on a visit, among them - so a place respawned while its respawner stands in it is as respawned to the others
//   too, and not as it was till they left it (Respawned). A world-map tile goes out too
//   (SharedWorld.TileApply) when its seeds are set, when one of its dungeon's values is (its floor seeds, saved floor graphs,
//   boss, open, cage, mob levels, contract...), and when a location on it is
//   saved - leaving a dungeon floor, its graph is saved into the dungeon's maps in place.
// - Caught up: a client coming into the host's world asks for a copy of everything the host has - every location's
//   state and every tile - which goes out a few a frame.
// - One sky: the host's weather and fog; a client in its world rolls none of its own.
// Only between games in the same world (the seed) - and a client only once it plays the host's save.
public sealed class WorldSync
{
    // (How many locations and tiles of a copy go out a frame.)
    private const int CopyLocationsPerFrame = 4;
    private const int CopyTilesPerFrame = 20;

    // (A dungeon's reset timer counts down every hour on every dungeon, in every game alike - the clock is shared - so
    // it isn't news to send; it goes along with the rest when anything else is.)
    private const string DungeonResetKey = "dungeon_reset";

    // (What a tile's dungeon can be - the types scr_dungeonGetParameters builds a room pool for.)
    private static readonly string[] DungeonTypes = { "Crypt", "Cave", "Church", "Catacombs", "Bastion" };

    // A dungeon modification's curse on the player, by its object's name: the catacombs' Blood Hex and the
    // crypt's miasma, maddening whispers and blasphemous ritual. Made only at a dungeon floor's making, while
    // its boss lives - nowhere else (OffDungeonCurse).
    private static readonly string[] DungeonCurses = { "o_db_fever", "o_db_miasma", "o_db_whispers", "o_db_ritual" };

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly JoinManager _join;
    private readonly AreaOwnership _ownership;
    // Tiles whose seeds or dungeon were set here, to send.
    private readonly HashSet<WorldTile> _changedTiles = new();
    // Tile words received while they couldn't be applied (between rooms: no player yet) - tried again each frame
    // (SharedWorld.TileApply false). Dropped for good, a dungeon floor seeded from the word it missed was another
    // dungeon under the same door.
    private readonly List<string> _pendingTiles = new();
    // Host: players waiting for a copy, and the one being copied (where it's got to).
    private readonly Queue<int> _copyQueue = new();
    private int _copyTo = -1;
    private List<(string Location, GmValue Room, GmValue Preset)> _copyLocations = new();
    private List<WorldTile> _copyTiles = new();
    private int _copyLocation, _copyTile;
    // What a tile's word was when last sent (by its Tag): the same word again isn't news. The game rewrites
    // what it reads - a settlement's counts among them - and a tile re-sent for that would come back applied,
    // be read and be re-sent here forever.
    private readonly Dictionary<string, string> _sentTiles = new();
    private bool _wasInWorld;
    // Frames on the room we're in (a new one starts it over), the checks in a row that found the boss's floor
    // without its boss while a dungeon modification's curse stood on us (CurseTick), and whether that check has
    // said what it saw here.
    private int _roomFrames, _bosslessChecks;
    private bool _bossCheckSaid;
    // Whether we're following the owner of our place (as of the last frame we were in it): leaving it, our copy isn't sent.
    private bool _following;
    private int _frame;
    private string _weatherSent = "";

    public WorldSync(ModContext context, Session session, JoinManager join, AreaOwnership ownership)
    {
        _context = context;
        _session = session;
        _join = join;
        _ownership = ownership;
        SharedWorld.Logger = context;
        session.On<WorldDataPacket>(Receive);
        ItemLists.GuardLoading(context);
        ItemLists.GuardCamp(context);
        new PlaceRepair(context);
        new NpcDoorGuard(context);
        new NpcWorkGuard(context);
        new NpcAnimationGuard(context);
        session.PlayerLeft += player =>
        {
            if (_copyTo == player.Slot)
                _copyTo = -1;
        };

        Scripts.scr_globaltile_seed_validate.Before(context, call =>
        {
            if (SharedWorld.TileSeedValidate(Arg(call, 0), Arg(call, 1), Arg(call, 2)) is { } tile)
                _changedTiles.Add(tile);
            return true;
        });
        // A tile's own value set (scr_globaltile_set: the location's keys - a room's rent among them): its tile to
        // send, the data map with it now (TileExport). Applied news doesn't go back out (ApplyingNews), and out of
        // the shared world what's queued is dropped (Tick), so a world's own load says nothing. A rent's word set is
        // said as it happens: a room booked here is the trace of it the others' beds sleep on.
        Scripts.scr_globaltile_set.Before(context, call =>
        {
            if (!SharedWorld.ApplyingNews)
            {
                //if (Arg(call, 0).AsString is { } key && key.StartsWith("rent"))
                //    _context.Log($"The room's rent: {key} = {Arg(call, 1).AsReal:0} at the tile we're on");
                QueueTile(Arg(call, 2), Arg(call, 3));
            }
            return false;
        });
        // A repair for tiles the data sync's first build poisoned: an enter marker's list is a data structure this
        // game owns, and that first build sent its number across - the receiver's tile pointed at a structure that
        // isn't there, and the game's own marker step died reading it (scr_enterMarkerExists). A marker's step over
        // such a tile heals it: the dead word deleted, and the game's own list made anew as the marker adds itself.
        context.OnCode("gml_Object_o_enter_marker_Step_0", before: (_, _) =>
        {
            if (WorldMap.PlayerCell is not { } tile || tile.Saved is not { } saved
                || saved["enterMarkersList"] is not { Kind: GmKind.Real } list
                || SharedWorld.LiveStructure(list))
                return false;
            Game.CallBuiltin("ds_map_delete", saved, "enterMarkersList");
            _context.Log($"The enter markers' list at {tile.Tag} was another game's structure - deleted; the marker makes its own");
            return false;
        });
        // What a bed here says, and the word of the rent it read it from (0: the rent refuses it - not booked on
        // this tile, or run out; 1: wanted here; 2: angered mobs near; 3: a fatal status on us; 4: sleepable). The
        // trace of a room booked on another screen: if the bed refuses, the word says whether the rent arrived.
        Scripts.scr_bed_get_state.After(context, call =>
        {
            if (WorldMap.PlayerCell is not { } tile) return;
        });
        // A dungeon's value set - a number or text, a map, a list: its tile to send.
        Func<ScriptCall, bool> dungeonSet = call =>
        {
            if (!SharedWorld.ApplyingNews && Arg(call, 0).AsString is { } key && key != DungeonResetKey)
                QueueTile(Arg(call, 2), Arg(call, 3));
            return false;
        };
        Scripts.scr_globaltile_dungeon_set.Before(context, dungeonSet);
        Scripts.scr_globaltile_dungeon_set_map.Before(context, dungeonSet);
        Scripts.scr_globaltile_dungeon_set_list.Before(context, dungeonSet);
        // A floor's layout seed: the vanilla roll, drawn from the world seed's - and the generator left as the script leaves
        // it, seeded with the floor's seed (scr_dungeonFloorSeedSet), which the whole floor is then built from. (Put back
        // to random afterwards, as WithSeed does, each game built the rest of the floor its own way: the same seed, a
        // different floor.) Which floors are special: drawn from the world seed's too, then the game's random carries on.
        // Held tile words are applied first (FlushPendingTiles): this floor builds from the word it was sent - the
        // stored seed in it wins over the derived one in the original - not from the derived seed alone.
        // (The entrance door counts the floor up (c_dungeon_enter's alarm 5: floor_counter += 1) from whatever the
        // counter stands at: a game carrying -1 (a load's groundLevel, JoinManager.FixFloorCounter) enters its first
        // floor at 0 where the host's reads 1 - a different place (r_dungeon_generate vs r_dungeon_generate#f1: the
        // same dungeon, alone in it). No floor is negative: corrected here, at the door, so the count starts right.)
        context.OnCode("gml_Object_c_dungeon_enter_Alarm_5", before: (_, _) =>
        {
            if (Game.Global["floor_counter"] is { Kind: GmKind.Real } counter && counter.AsReal < 0)
            {
                Game.Global["floor_counter"] = 0;
                _context.Log($"The entrance door counted floors up from {counter.AsReal:0} - no floor is negative: corrected to 0");
            }
            return false;
        });
        Scripts.scr_dungeonFloorSeedGenerate.Before(context, call =>
        {
            FlushPendingTiles();
            // (Generating in a dungeon at floor 0 or below (above): the floor in hand is the first at least -
            // scr_dungeonGetCurrentFloorNumber already reads it so - and the place we stand in should say so.)
            if (Game.Global["floor_counter"] is { Kind: GmKind.Real } counter && counter.AsReal < 1)
            {
                Game.Global["floor_counter"] = 1;
                _context.Log($"Generating a dungeon floor at counter {counter.AsReal:0} - corrected to 1, the floor in hand");
            }
            long seed = SharedWorld.DungeonSeed(1, WorldMap.DungeonFloor);
            if (seed < 0)
                return false;
            if (WorldMap.PlayerCell is { } cell)
            {
                string type = cell.Dungeon is { } dungeon && dungeon["dungeon_type"] is { Kind: GmKind.String } t ? t.AsString : "-";
                string word = cell.Dungeon is { } own && own["DungeonSeed"] is { Kind: GmKind.String } w ? w.AsString : "";
                _context.Log($"Dungeon floor {WorldMap.DungeonFloor} at {cell.Tag}: type {type}, DungeonSeed \"{word}\" - derived seed {seed}");
            }
            Game.CallBuiltin("random_set_seed", (double)seed);
            call.Result = Scripts.scr_dungeonFloorSeedGenerate.CallOriginal(call);
            return true;
        });
        Scripts.scr_dungeonSpecialRoomInit.Before(context, call =>
            Seeded(call, Scripts.scr_dungeonSpecialRoomInit, SharedWorld.DungeonSeed(2, 0)));
        // The dungeon's settings come from its tile's dungeon map (scr_dungeonSetSettings). A client coming into the
        // world reads them before the copy's word for the tile has arrived (the copy goes out a few tiles a frame) -
        // entering the dungeon then, its type reads as no word at all (-4): no room pool is built for it
        // (scr_dungeonGetParameters matches no type), and the floor's generation dies on the empty pool
        // ("Data structure with index does not exist", ds_unique_object_get from o_dungeon_controller's user
        // event 15). Such a floor builds as the game's plainest dungeon instead; the copy's word for the tile fills
        // in behind it (TileApply), and the floors after it are built as the dungeon really is.
        Scripts.scr_dungeonSetSettings.After(context, call =>
        {
            if (call.Result.AsStruct is not { } settings
                || settings["DungeonType"] is { Kind: GmKind.String } type && DungeonTypes.Contains(type.AsString))
                return;
            settings["DungeonType"] = "Catacombs";
            _context.Log("The dungeon's tile had no word of its type yet - its floor builds as a catacombs until the copy's word arrives");
        });
        // A floor rejected: counted, for its next seed.
        context.OnCode("gml_Object_o_dungeon_controller_Other_15", before: (_, _) =>
        {
            SharedWorld.DungeonRetry();
            return false;
        });
        // A dungeon modification's curse on us (DungeonCurses): made turn-less at a floor's making while the
        // boss lives, and taken off by the game itself as the dungeon is left - its room-end event destroys it
        // when the floor counter stands at 0, the surface. In a shared world the counter can stand at -1 by
        // then (a refused exit spends the stairs' decrement all the same - TransitGuard's case - and the next
        // click spends another; a load hands -1 on, as at the door above): the game's `== 0` misses, and a
        // turn-less curse rides out of the dungeon with us for good. So on the surface - no dungeon controller
        // standing, no floor counted - what's of the four is still on us comes off at every room entered
        // (OffDungeonCurse): the boss room's exit, and a curse a save kept from before it.
        Rooms.OnEntered(context, _ =>
        {
            // (A new room: the bossless check below starts over on it.)
            _roomFrames = _bosslessChecks = 0;
            _bossCheckSaid = false;
            if (!_join.InSharedWorld || WorldMap.Floor > 0 || Gm.InstanceExists(GameObjectId.o_dungeon_controller))
                return;
            OffDungeonCurse();
        });
        // A location saved as we leave it: to the others, if we were running it.
        Locations.OnSaved(context, LocationSaved);
        // A place respawned (scr_locationTriggerRespawnBase/Grow/Containers - we entered it once the timestamps
        // it was left with ran out, or a tile's reset or a situation ran it): the reset goes to this game's own
        // saved state - its presets' flags in locationsRoomsDataMap - and location state only goes out as a place
        // is left (LocationSaved above), so to the others the place stays as it was before the respawn: their
        // spawners still marked spent, and a visit there finds it as it was, not as it respawned - till whoever
        // respawned it leaves it, or a re-join's full copy (ClientTick) sets it right. So the respawn sends what
        // this game has of the place now (Respawned): the flags just reset, the entities as they were when it was
        // last left - what the host's copy would send (CopyList), only at the respawn's own moment.
        Scripts.scr_locationTriggerRespawnBase.After(context, call => Respawned(Arg(call, 0), Arg(call, 1)));
        Scripts.scr_locationTriggerRespawnGrow.After(context, call => Respawned(Arg(call, 0), Arg(call, 1)));
        Scripts.scr_locationTriggerRespawnContainers.After(context, call => Respawned(Arg(call, 0), Arg(call, 1)));
        // A client in the host's world takes its weather instead of rolling its own.
        Scripts.scr_weatherEveryHourUpdate.Before(context, call => _join.ClientInWorld);
        Scripts.scr_weatherEveryMinuteUpdate.Before(context, call => _join.ClientInWorld);
        Scripts.scr_smokeEveryHourUpdate.Before(context, call => _join.ClientInWorld);
        Scripts.scr_smokeEveryMinuteUpdate.Before(context, call => _join.ClientInWorld);
    }

    public void Clear()
    {
        _changedTiles.Clear();
        _pendingTiles.Clear();
        _sentTiles.Clear();
        _copyQueue.Clear();
        _copyTo = -1;
        _wasInWorld = false;
        _roomFrames = _bosslessChecks = 0;
        _bossCheckSaid = false;
        _following = false;
        _weatherSent = "";
    }

    // Off of our player: a dungeon modification's curse (DungeonCurses) still standing after the dungeon was
    // left for the surface - the game's own room-end taking missed it (above). Destroyed with its own Destroy
    // event, as the game's destruction does (off the buffs list, its stat changes undone). None of the four is
    // made anywhere but a dungeon floor, so none standing here is wanted. A negative floor counter - the miss's
    // reason - is set to the surface's 0 with it, as at the door and the generation above.
    private void OffDungeonCurse()
    {
        Instance player = OurPlayer.Instance;
        if (!player.IsNone && player.Exists)
        {
            foreach (var effect in UnitEffects.On(player).ToList())
            {
                if (!effect.Instance.Exists || !DungeonCurses.Contains(effect.Name))
                    continue;
                string name = effect.Name;
                effect.Instance.Destroy();
                _context.Log($"Out of a dungeon: {name} was still on us - taken off (the game's room-end taking missed it)");
            }
        }
        int floor = WorldMap.Floor;
        if (floor < 0)
        {
            Game.Global["floor_counter"] = 0;
            _context.Log($"Out of a dungeon: the floor counter stood at {floor} - no floor is negative: corrected to 0");
        }
    }

    // Whether one of the four dungeon curses (DungeonCurses) is on our player.
    private static bool Cursed(Instance player)
        => !player.IsNone && player.Exists
            && UnitEffects.On(player).Any(effect => DungeonCurses.Contains(effect.Name));

    // Whether the boss is somewhere in this room - off screen too (a culled instance is still there).
    private static bool BossHere()
        => Instances.All(GameObjectId.o_enemy, true).Any(unit => unit.Get("isMiniboss").AsBool);

    // How many bosses are in this room - off screen too (a culled instance is still there).
    private static int BossesHere()
        => Instances.All(GameObjectId.o_enemy, true).Count(unit => unit.Get("isMiniboss").AsBool);

    // A dungeon's boss killed before this version knew it: the flag (boss_alive) can stand true in a game that
    // never took the boss's last word (inside a live floor the tile's dungeon copy is left alone - TileApply;
    // and a stale word of another game can put it back), so entering again set the dungeon modification's
    // curse anew with no boss left to lift it. The boss is on the deepest floor (its exit there is the Boss room
    // - o_dungeon_controller's user event 25): on it, a curse on us with no boss anywhere in the room, five
    // checks in a row (half a second each), is that state - the flag is corrected (the game's setter) and the
    // curse taken off. The five in a row let the floor's units all be there first (a follower's copies bound
    // from the owner's roster among them). One line says what the first check saw, so a report's log tells
    // which part kept it from going (the floor, the flag, the boss, the curse).
    private void CurseTick()
    {
        if (!_join.InSharedWorld || !Gm.InGame)
            return;
        if (++_roomFrames % 30 != 0)
            return;
        Instance player = OurPlayer.Instance;
        if (WorldMap.PlayerCell?.Dungeon is not { } dungeon || !Gm.InstanceExists(GameObjectId.o_dungeon_controller)
            || !Cursed(player))
        {
            _bosslessChecks = 0;
            return;
        }
        // (The floor in hand: the counter's, or the first when it reads none - scr_dungeonGetCurrentFloorNumber.)
        int floors = dungeon["dungeon_amountFloors"].AsInt;
        int floor = Math.Max(1, WorldMap.Floor);
        int bosses = BossesHere();
        if (!_bossCheckSaid)
        {
            _bossCheckSaid = true;
            _context.Log($"Dungeon boss check: floor {floor}/{floors} at {WorldMap.PlayerCell?.Tag}, boss_alive {dungeon["boss_alive"].AsBool}, miniboss(es) {bosses}, a dungeon curse on us");
        }
        if (!dungeon["boss_alive"].AsBool || floors <= 0 || floor != floors || bosses > 0)
        {
            _bosslessChecks = 0;
            return;
        }
        if (++_bosslessChecks < 5)
            return;
        _bosslessChecks = 0;
        Game.CallScript("scr_globaltile_dungeon_set", default, "boss_alive", false);
        _context.Log("No boss on the boss floor and a dungeon curse on us: the boss was killed before the flag was known - boss_alive set false, the curse taken off");
        OffDungeonCurse();
    }

    // Whether we share our world: the host in a world with players, a client in the host's.
    private bool Sharing => _session.Mode switch
    {
        Session.SessionMode.Host => JoinSave.HostInWorld() && _session.Players.Any(),
        Session.SessionMode.Client => _join.ClientInWorld,
        _ => false,
    };

    // Each frame.
    public void Tick()
    {
        bool sharing = Sharing;
        // (Our role where we are - kept while the game saves the place we're leaving, before we're anywhere else.)
        if (OurPlayer.State()?.Place is { } here && here == _ownership.Place)
            _following = _ownership.Role == AreaRole.Follower;
        else if (_ownership.Place == null)
            _following = false;
        if (_session.Mode == Session.SessionMode.Client)
            ClientTick();
        // (Tile words that arrived between rooms: applied now their moment has a player - before this frame's
        // sends, so a dungeon entered this frame builds from the word it was sent.)
        if (Gm.InGame)
            FlushPendingTiles();
        CurseTick();
        if (!sharing)
        {
            _changedTiles.Clear();
            _sentTiles.Clear();
            return;
        }
        foreach (WorldTile tile in _changedTiles)
        {
            string state = SharedWorld.TileExport(tile);
            if (state.Length == 0 || (_sentTiles.TryGetValue(tile.Tag, out string? was) && was == state))
                continue;
            _sentTiles[tile.Tag] = state;
            Send(WorldData.Tile, state);
        }
        _changedTiles.Clear();
        if (_session.Mode == Session.SessionMode.Host)
        {
            CopyTick();
            WeatherTick();
        }
    }

    private void ClientTick()
    {
        // In the host's world now: ask for everything it has - once, as we come into it (not again at each room change: the
        // game's between rooms for a moment then - and a copy of everything again brought back the host's older copies of
        // the places we'd just been in). The tiles of the world we played alone are emptied first: their word for a cell
        // reads otherwise than the host's (a tile of ours is a different location in our world than in theirs), and a
        // crossing that reads it loads the wrong place - a client crossing a tavern's floors landed in the pine forest
        // their own world had on the cell. The locations aren't: the save we were let in with is the host's world's own
        // (JoinSave.BuildSave), its states the host's as it stood - emptying them here left us stateless for every floor
        // but what its copy trickles back (a floor's word refused while we stand in it, LocationStore; words dropped
        // between rooms; floors entered before their word arrives), and a floor entered stateless opens its rebuild gate
        // (flag 1's default with no preset data) - foes afresh on a floor the party cleared, ours to the owner's roster
        // from there, and saved over when we leave. (Our own save file keeps our world for our return.)
        if (!_join.ClientInWorld)
            _wasInWorld = false;
        else if (Gm.InGame && !_wasInWorld)
        {
            _wasInWorld = true;
            // (Tile words held from the world we just left are another world's: dropped.)
            _pendingTiles.Clear();
            if (Game.Global["globalmapLocationsDataMap"].AsDsMap is { Exists: true } tiles)
                Game.CallBuiltin("ds_map_clear", tiles);
            _session.Send(new WorldDataPacket(WorldData.CopyRequest, SharedWorld.WorldSeed(), Array.Empty<byte>()), to: 0);
            _context.Log("In the host's world: our own world's tiles cleared, the location states we loaded with kept - asking for its copy of the world");
        }
    }

    // (Held tile words applied, each frame - and at a dungeon floor's generation, below, whose seed they carry.)
    // Their own order kept: newest last, applied oldest first, a later word for a tile overwriting an earlier.
    private void FlushPendingTiles()
    {
        for (int i = 0; i < _pendingTiles.Count;)
        {
            SharedWorld.BeginApplying();
            bool applied;
            try { applied = SharedWorld.TileApply(_pendingTiles[i]); }
            finally { SharedWorld.EndApplying(); }
            if (applied)
                _pendingTiles.RemoveAt(i);
            else
                i++;
        }
    }

    // ---- locations ----

    private void LocationSaved(LocationPreset saved)
    {
        if (!Sharing)
            return;
        // (A dungeon floor's save said of as it's left - what goes out, what's left to the owner's, what has
        // nothing to send: a floor a party cleared coming back with foes is a question of whose state the
        // rebuild reads, and these are the words that go out. DungeonTrace watches the reading.)
        bool traced = saved.Room.AsString.StartsWith("r_dungeon", StringComparison.Ordinal);
        string what = $"{saved.Location} / {saved.Room.AsString} / {saved.Tag.AsString}";
        // A game following the place's owner leaves the owner's copy as the real one.
        if (_following)
        {
            if (traced)
                _context.Log($"Location {what}: left as a follower - our save of it (flags {(int)saved.Flags}, {(saved.HasSaveData ? "entities saved" : "no entities")}) left to the owner's, not sent");
            return;
        }
        string state = saved.Export() is { EntitiesJson: not null } export ? SharedWorld.Portable(export).ToJson() : "";
        if (state.Length > 0)
        {
            if (traced)
                _context.Log($"Location {what}: left with flags {(int)saved.Flags}, entities saved - sent");
            Send(WorldData.Location, state);
        }
        else if (traced)
            _context.Log($"Location {what}: left with flags {(int)saved.Flags}, no entities saved - nothing sent");
        // Its tile too: leaving a dungeon floor, the floor's graph is saved in the dungeon's maps, filled in place
        // (no setter to hook).
        QueueTile(GmValue.Undefined, GmValue.Undefined);
    }

    // A place respawned (the world-map cell its tile stands on): its saved state as it is now - the flags the
    // respawn reset, the entities as they were when it was last left - to the others (as LocationSaved sends a
    // place being left), so their next visit there loads it as respawned and not as it was. Every room and preset
    // of the place the game has saved state for (the respawn's flags go over all of them - scr_locationFlagSet);
    // a preset with no entities to say exports nothing (as LocationSaved's does not). Nothing when we're not
    // sharing, when the news being applied ran the respawn (ApplyingNews - the game whose word ran a situation
    // says its own), or when this game has no saved state of the place at all (a first visit builds it fresh
    // here, and the others' word of it is left as it is). A follower's respawn goes out too: the reset flags are
    // the world's news whoever's hand ran them (the owner's leave-save overwrites it after, as anywhere).
    private void Respawned(GmValue x, GmValue y)
    {
        if (!Sharing || SharedWorld.ApplyingNews || x.Kind != GmKind.Real || y.Kind != GmKind.Real)
            return;
        string tag = Locations.TagAt((int)x.AsReal, (int)y.AsReal);
        if (Locations.Get(tag) is not { } location)
            return;
        foreach (GmValue room in location.Rooms)
            if (location.Room(room) is { } r)
                foreach (GmValue preset in r.Presets)
                {
                    string state = SharedWorld.LocationExport(tag, room, preset);
                    if (state.Length > 0)
                        Send(WorldData.Location, state);
                }
    }

    // ---- the host's copy for a newcomer ----

    private void CopyTick()
    {
        if (_copyTo < 0)
        {
            if (!_copyQueue.TryDequeue(out int next))
                return;
            _copyTo = next;
            (_copyLocations, _copyTiles) = SharedWorld.CopyList();
            _copyLocation = _copyTile = 0;
            string name = _session.Players.FirstOrDefault(p => p.Slot == next)?.Name ?? "a player";
            _context.Log($"Copying our world to {name}: {_copyLocations.Count} locations, {_copyTiles.Count} tiles");
            // (The weather too.)
            _weatherSent = "";
        }
        // (Each as it is now: the list is only which ones.)
        for (int i = 0; i < CopyTilesPerFrame && _copyTile < _copyTiles.Count; i++)
        {
            Send(WorldData.Tile, SharedWorld.TileExport(_copyTiles[_copyTile++]), _copyTo);
        }
        for (int i = 0; i < CopyLocationsPerFrame && _copyLocation < _copyLocations.Count; i++)
        {
            var (location, room, preset) = _copyLocations[_copyLocation++];
            Send(WorldData.Location, SharedWorld.LocationExport(location, room, preset), _copyTo);
        }
        if (_copyTile >= _copyTiles.Count && _copyLocation >= _copyLocations.Count)
            _copyTo = -1;
    }

    // ---- weather ----

    // Host: our weather and fog to everyone, checked twice a second, sent when it changes.
    private void WeatherTick()
    {
        if (++_frame % 30 != 0)
            return;
        string state = SharedWorld.WeatherState();
        if (state.Length == 0 || state == _weatherSent)
            return;
        _weatherSent = state;
        Send(WorldData.Weather, state);
    }

    // ---- network ----

    private void Send(WorldData kind, string state, int to = Session.Everyone)
    {
        if (state.Length > 0)
            _session.Send(new WorldDataPacket(kind, SharedWorld.WorldSeed(), JoinCompression.Compress(state)), to);
    }

    private void Receive(RemotePlayer sender, WorldDataPacket packet)
    {
        // Only from and for a game in our world.
        if (!Sharing || packet.Seed != SharedWorld.WorldSeed())
            return;
        switch (packet.Kind)
        {
            case WorldData.CopyRequest when _session.Mode == Session.SessionMode.Host:
                if (_copyTo != sender.Slot && !_copyQueue.Contains(sender.Slot))
                    _copyQueue.Enqueue(sender.Slot);
                break;
            case WorldData.Location:
                string result = SharedWorld.LocationStore(JoinCompression.Decompress(packet.Data));
                if (result.Length > 0)
                    _context.Log($"From {sender.Name}: {result}");
                break;
            case WorldData.Tile:
                // (Applying another's tile: while it's in, no tile write of ours is news - theirs already has it,
                // and no shared call of ours goes out for it - they're making the same writes themselves. One that
                // arrives between rooms (no player yet to apply it into) is held and tried again next frame.)
                string tileJson = JoinCompression.Decompress(packet.Data);
                SharedWorld.BeginApplying();
                try
                {
                    if (!SharedWorld.TileApply(tileJson) && !_pendingTiles.Contains(tileJson))
                        _pendingTiles.Add(tileJson);
                }
                finally { SharedWorld.EndApplying(); }
                break;
            case WorldData.Weather when _session.Mode == Session.SessionMode.Client && sender.Slot == 0:
                SharedWorld.WeatherApply(JoinCompression.Decompress(packet.Data));
                break;
        }
    }

    // A world-map tile to send (undefined: the one we're on).
    private void QueueTile(GmValue x, GmValue y)
    {
        if (WorldMap.PlayerCell is { } here)
            _changedTiles.Add(new WorldTile(x.IsUndefined ? here.X : x.AsInt, y.IsUndefined ? here.Y : y.AsInt));
    }

    // A script run with the game's random seeded (a dungeon seed: -1, none - as vanilla).
    private static bool Seeded(ScriptCall call, Script script, long seed)
    {
        if (seed < 0)
            return false;
        call.Result = Game.WithSeed(seed, () => script.CallOriginal(call));
        return true;
    }

    private static GmValue Arg(ScriptCall call, int index) => index < call.Args.Length ? call.Args[index] : GmValue.Undefined;
}
