using System;
using System.Linq;
using System.Text.Json.Nodes;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.World;
using StoneshardMP.Net;
using StoneshardMP.Net.Packets;

// The caravan moving to another tile (its arrival: the host's tells the others), and its world-map travel button (a
// client's is refused: the host moves it).
[assembly: HookScript(nameof(Scripts.scr_caravanPositionSet))]

namespace StoneshardMP.Features.Caravan;

// One caravan for the whole party, the host's:
// - Its state - global.caravanDataMap: the tile it's on, its movement cooldown, its upgrades, followers (their loyalty,
//   perks, time spent), events, camp and appearance - is kept alike in every game. The host sends it as it changes (and
//   to anyone coming in); a client whose own action changed it (an upgrade, a recruit, an event) sends it to the host,
//   which takes it and sends it on. Taken in place (DsMap.AssignFrom), so the game's globals pointing into it
//   (global.caravanUpgradesList, global.caravanFollowersList...) stay good. Its camp is in it too (roomMap,
//   global.caravanRoomMap: what the camp had as it was last left - the foraging spots' harvest, the coop, the horses,
//   the campfire's pot and what's in it, kept so its item lists are ours and a save writes them whole, the game's own
//   rot with them (ItemLists.Take)), so what one player foraged there is gone for everyone; players at the camp
//   together share its ground loot (LootSync).
// - Its storage - the four tabs, caravanStashDataList1-4, where its fodder is too - is shared live, many players in it
//   at once, cell by cell and tab by tab, as a container is (ChestSync: the storage is one of its windows).
// - Only the host moves it (the world map's travel button, riding with it or sending it ahead by pigeon - a client's is
//   refused, with why). When it arrives at a new tile, players at its old camp - on that tile, outdoors on the surface -
//   come along: they travel to the new camp. Players elsewhere stay where they are. (Its travel time passes for
//   everyone as the host's clock: SleepSync.)
//   The travel is shown as it goes (CaravanRidePacket, the host's): while its confirm window is open the reach square
//   shows around the host - who'd ride along, as a coachman's paid ride shows it - and once they ride, everyone within
//   it goes into the dark (the sleep's black, "X rides with the caravan...") till the move brings them out at the new
//   camp. The camp is one tile, but players spread across its room: the reach says who comes, and it shows before the
//   ride starts, so they can step into it.
public sealed class CaravanSync
{
    private const int Interval = 30;

    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    // What we last had of the state - sent, or taken - so a change of ours is told from one we were given.
    private string _state = "";
    private string _present = "";
    private int _frame;
    // The caravan keys that have failed to be taken (each said once).
    private readonly System.Collections.Generic.HashSet<string> _failedKeys = new();
    // The tile the caravan is on: the host's alone. A client is told where the caravan is; it doesn't say - and what
    // it says is stale at best (the caravan has moved since it was told). Taken, the host's camp would be built where
    // the caravan isn't - the wild animals with it, and the camp's people nowhere - and the word would go on to the
    // others: the caravan would lose its place for good.
    private static readonly string[] PositionKeys = { "gridX", "gridY" };
    // A client: the camp as the host last sent it (its keys in CampKeys, portable JSON), and whether our game last saved
    // the camp while following the host there. Following, our copies of its units - horses, dummies, the coop's
    // chickens - are taken away (the host's are the real ones: AreaUnits), so the camp our game saved as we left had
    // none; sent to the host, which took it, the chickens were gone for everyone the next time the caravan set up there,
    // and the coop's eggs stopped (#75). What we send then has the host's camp in it instead.
    private static readonly string[] CampKeys = { "roomMap", "chickenTimestampsList" };
    private readonly AreaOwnership _ownership;
    private JsonObject? _hostCamp;
    private bool _campFollowed;
    private readonly ModLocalization _texts;    // Host: the travel the others were last told of (CaravanRidePacket's phase; 0: none), when it was last said, and
    // the confirm window's object (read once).
    private byte _phase;
    private long _saidAt;
    private int _confirmObject = -1;
    // Client: the host's travel as heard - the place and cell its reach shows around - and whether we ride along in
    // the dark (the ride under way; when it was last heard).
    private (string Place, Cell Cell)? _reach;
    private bool _riding;
    private long _ridingHeardAt;

    public CaravanSync(ModContext context, Session session, AreaOwnership ownership, PlayerManager players,
        Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        _texts = context.Localization;
        // (The camp saved as it's left: whether we were only following there.)
        context.OnCode("gml_Object_o_caravanSaver_Other_10", before: (_, _) =>
        {
            _campFollowed = _session.Mode == Session.SessionMode.Client && _ownership.Role == AreaRole.Follower;
            return false;
        });
        session.On<CaravanDataPacket>(ReceiveData);
        session.On<CaravanMovedPacket>(ReceiveMoved);
        session.On<CaravanRidePacket>(ReceiveRide);
        // (The reach's square: around the host while they arrange the travel or ride with it.)
        players.CaravanReach = slot => slot == 0 && _reach is { } reach ? reach.Cell : null;
        session.PlayerLeft += player => { if (player.Slot == 0) { _reach = null; EndDark(); } };
        // (The cart's ride on the world map - 0 riding with it, 1 sent ahead by pigeon - and its arrival, the
        // travel's sleep: 13 riding, 14 by pigeon.)
        Scripts.scr_globalmapCutsceneCartCreate.After(context, call =>
        {
            if (call.Args.Length < 1 || call.Args[0].Kind != GmKind.Real)
                return;
            if (call.Args[0].AsInt == 0)
                Tell(CaravanRidePacket.Riding);
            else if (call.Args[0].AsInt == 1)
                Tell(CaravanRidePacket.Over);
        });
        Scripts.scr_smoothSaveSleep.Before(context, call =>
        {
            if (call.Args.Length >= 2 && call.Args[1].Kind == GmKind.Real && call.Args[1].AsInt is 13 or 14)
                Tell(CaravanRidePacket.Over);
            return false;
        });
        // (The world map's caravan travel - riding with it, or sending it by pigeon: only the host's.)
        context.OnCode("gml_Object_o_globalmapInteractiveCaravan_Other_22", before: (_, _) => Refused());
        // (It's arrived somewhere new - the host's: where from and to, for those at its old camp.)
        Scripts.scr_caravanPositionSet.Before(context, call =>
        {
            if (_session.Mode == Session.SessionMode.Host && Ready && call.Args.Length >= 2
                && Caravan() is { } caravan && caravan["gridX"] is { Kind: GmKind.Real } x && caravan["gridY"] is { Kind: GmKind.Real } y
                && x.AsInt >= 0)
                _session.Send(new CaravanMovedPacket(x.AsInt, y.AsInt, call.Args[0].AsInt, call.Args[1].AsInt));
            return false;
        });
    }

    public void Clear()
    {
        _state = _present = "";
        _hostCamp = null;
        _campFollowed = false;
        _phase = 0;
        _reach = null;
        _pendingCamp = null;
        EndDark();
    }

    private bool Ready => _session.Connected && _inSharedWorld() && SaveData.Available;

    private static DsMap? Caravan() => Game.Global["caravanDataMap"].AsDsMap is { Exists: true } map ? map : null;

    private string HostName => _session.Players.FirstOrDefault(p => p.Slot == 0)?.Name ?? "the host";

    // A client at the world map's caravan travel: no.
    private bool Refused()
    {
        if (_session.Mode != Session.SessionMode.Client || !_inSharedWorld())
            return false;
        Gm.AudioPlaySound(Sound.snd_mouse_skill_denied, 4);
        Game.CallScript("scr_actionsLogAddMessage", default, $"Only {HostName} can move the caravan.");
        return true;
    }

    public void Tick()
    {
        if (!Ready)
        {
            if (!_session.Connected)
                Clear();
            return;
        }
        if (++_frame % Interval != 0)
            return;
        Ride();
        // (Someone's come into the world: the host's state again, for them.)
        string present = string.Join(",", _session.Players.Where(p => p.State != null).Select(p => p.Slot).OrderBy(s => s));
        bool fresh = present != _present;
        _present = present;
        if (Caravan() is { } caravan)
            Share(caravan.ToJson(), ref _state, fresh);
    }

    // Ours to send - if it's changed since we last had it (our action changed it), or, the host, to someone new.
    private void Share(string json, ref string last, bool fresh)
    {
        bool host = _session.Mode == Session.SessionMode.Host;
        if (json == last && !(host && fresh && _session.Players.Any()))
            return;
        last = json;
        // (The camp's containers' items as their contents, not our numbers for them: ItemLists.)
        string sent = WithHostCamp(ItemLists.Portable(json));
        _session.Send(new CaravanDataPacket(JoinCompression.Compress(sent)), host ? Session.Everyone : 0);
    }

    // A client: the camp as the host sent it, kept (see _hostCamp).
    private void KeepHostCamp(string json)
    {
        if (JsonNode.Parse(json) is not JsonObject given)
            return;
        var camp = new JsonObject();
        foreach (string key in CampKeys)
            if (given[key] is { } part)
                camp[key] = part.DeepClone();
        _hostCamp = camp;
    }

    // What a client sends: the camp as the host last sent it, if our game saved it while only following there.
    private string WithHostCamp(string json)
    {
        if (!_campFollowed || _hostCamp == null || _session.Mode != Session.SessionMode.Client
            || JsonNode.Parse(json) is not JsonObject state)
            return json;
        foreach (var (key, part) in _hostCamp)
            state[key] = part?.DeepClone();
        return state.ToJsonString();
    }

    private void ReceiveData(RemotePlayer from, CaravanDataPacket packet)
    {
        bool host = _session.Mode == Session.SessionMode.Host;
        // (The host takes a client's; a client takes only the host's.)
        if (!Ready || (!host && from.Slot != 0))
            return;
        string json = JoinCompression.Decompress(packet.Data);
        if (!host)
            KeepHostCamp(json);
        // (The camp's containers' items made ours - another game's numbers for them are nothing here, or another list:
        // a campfire's pot read one and the game crashed entering the camp, #82 - and what's null left out.)
        if (Caravan() is not { } caravan || DsMap.FromJson(ItemLists.LocalAgainst(json, caravan.ToJson())) is not { } given)
            return;
        // (The host's own place on the map, kept whatever the client's state says of it.)
        bool hadX = caravan.Has("gridX"), hadY = caravan.Has("gridY");
        GmValue x = hadX ? caravan["gridX"] : GmValue.Undefined;
        GmValue y = hadY ? caravan["gridY"] : GmValue.Undefined;
        try { Merge(caravan, given, "caravanDataMap"); }
        finally { given.Destroy(); }
        if (host)
        {
            if (hadX) caravan["gridX"] = x; else caravan.Remove("gridX");
            if (hadY) caravan["gridY"] = y; else caravan.Remove("gridY");
        }
        // (The game's globals that point into the caravan's state, pointed at the map's own again: a list or a map
        // the merge made anew - ours had none - leaves the game's global pointing at the old one, and the camp is
        // built from the followers list the global points at: no one in it.)
        Relink();
        _state = caravan.ToJson();
        // (The host: what a client changed goes on to the others at its next look, now that it's ours.)
        if (host)
            _state = "";
    }

    // The game's globals that point into the caravan's state (the followers list the camp is built from, the events,
    // the camp's room), pointed at the map's own again after a merge.
    private static void Relink()
    {
        if (Caravan() is not { } caravan)
            return;
        if (caravan.GetList("upgradesList") is { } upgrades)
            Game.Global["caravanUpgradesList"] = upgrades.Id;
        if (caravan.GetList("followersList") is { } followers)
            Game.Global["caravanFollowersList"] = followers.Id;
        if (caravan.GetMap("eventsMap") is { } events)
        {
            Game.Global["caravanEventsMap"] = events.Id;
            if (events.GetList("caravan_events_triggered") is { } triggered)
                Game.Global["caravan_events_triggered"] = triggered.Id;
            if (events.GetList("caravan_scenes_triggered") is { } scenes)
                Game.Global["caravan_scenes_triggered"] = scenes.Id;
            if (events.GetMap("caravan_event_active") is { } active)
                Game.Global["caravan_event_active"] = active.Id;
            if (events.GetMap("caravan_event_postponed") is { } postponed)
                Game.Global["caravan_event_postponed"] = postponed.Id;
        }
        if (caravan.GetMap("roomMap") is { } room)
            Game.Global["caravanRoomMap"] = room.Id;
        if (caravan.GetMap("appearancesMap") is { } appearances)
            Game.Global["caravanAppearancesMap"] = appearances.Id;
    }

    // Whether a key is the caravan's place on the map.
    private static bool IsPosition(GmValue key)
        => key.Kind == GmKind.String && Array.IndexOf(PositionKeys, key.AsString) >= 0;

    // The given caravan state taken into ours in place, as DsMap.AssignFrom does - a key at a time, nested maps followed
    // down, so one that fails (the game stopped reading a map deep in it - "Packet receive failed", an SEHException in
    // AssignFrom, #73) is said by where it is and skipped, and the rest is still taken. A container's loot_list in it is
    // taken so its item lists are ours - owned, nested (ItemLists.Take) - and the save written of them keeps the items,
    // their rot with them.
    private void Merge(DsMap mine, DsMap given, string path)
    {
        foreach (GmValue key in mine.Keys)
            // (The caravan's place on the map is never taken away by a state that hasn't it: a client that never
            // learned it, or a state that lost it, would leave us without a place - the camp built nowhere, and the
            // wild animals with it.)
            if (!given.Has(key) && !IsPosition(key))
                Try(path, key, () => mine.Remove(key));
        foreach (GmValue key in given.Keys)
            Try(path, key, () =>
            {
                if (given.GetMap(key) is { } map)
                {
                    if (mine.GetMap(key) is { } nested)
                        Merge(nested, map, $"{path}.{key}");
                    else
                    {
                        // (Made empty and taken a key at a time, as ours is: a loot_list deep in it is then taken so
                        // its item lists are ours - owned - which a copy taken whole would leave held by their
                        // numbers alone, and the save written of numbers loads as nothing.)
                        DsMap made = DsMap.Create();
                        mine.AddMap(key, made);
                        Merge(made, map, $"{path}.{key}");
                    }
                }
                else if (given.GetList(key) is { } list)
                {
                    // (A container's loot_list is taken so its item lists stay ours - nested, owned, not held by
                    // their numbers: held so, the save's json_encode writes the numbers, and a load finds nothing
                    // behind them - the campfire's pot emptied of its food and its spoilage across a save. Any other
                    // list is taken as the game takes one.)
                    if (ItemLists.IsLootList(key))
                        TakeLootList(mine, list, key);
                    else if (mine.GetList(key) is { } nested)
                        nested.AssignFrom(list);
                    else
                    {
                        DsList made = DsList.Create();
                        made.AssignFrom(list);
                        mine.AddList(key, made);
                    }
                }
                else
                    mine[key] = given[key];
            });
    }

    // A loot_list of the caravan's state taken into ours: ours' own kept (ItemLists.Take copies their contents in
    // place where the given entries are the lists themselves), the given's made ours where they're numbers yet.
    private void TakeLootList(DsMap mine, DsList list, GmValue key)
    {
        if (mine.GetList(key) is { } nested)
            ItemLists.Take(nested, list);
        else
        {
            DsList made = DsList.Create();
            ItemLists.Take(made, list);
            mine.AddList(key, made);
        }
    }

    private void Try(string path, GmValue key, Action action)
    {
        try { action(); }
        catch (Exception e) when (e is System.Runtime.InteropServices.SEHException or InvalidOperationException)
        {
            if (_failedKeys.Add($"{path}.{key}"))
                _context.Log($"Caravan data: {path}.{key} couldn't be taken ({e.GetType().Name}: {e.Message}) - skipped");
        }
    }

    // ---- moving ----

    // The travel's phase kept true, each half-second: the host's - arranging while its confirm window stands, riding
    // on (said again now and then: one left in the dark comes out if its ride ends unheard) - and the client's, out
    // of the dark when the ride's word has stopped coming.
    private void Ride()
    {
        if (_session.Mode == Session.SessionMode.Host)
        {
            if (_phase == CaravanRidePacket.Arranging && !Confirming())
                Tell(CaravanRidePacket.Over);
            else if (_phase == 0 && Confirming())
                Tell(CaravanRidePacket.Arranging);
            else if (_phase == CaravanRidePacket.Riding && Environment.TickCount64 - _saidAt > 3000)
            {
                _phase = 0;
                Tell(CaravanRidePacket.Riding);
            }
            return;
        }
        // (The arrival heard while our own room change was under way: taken once it's done.)
        if (_pendingCamp is { } to)
        {
            // (Ride runs every half-second: about thirty of them is fifteen seconds.)
            if (!Gm.InGame || !_session.Connected || Rooms.IsChanging && ++_pendingFrames > 30)
            {
                _pendingCamp = null;
                EndDark();
                _context.Log("The caravan's arrival waited on a room change that never ended: staying");
            }
            else if (!Rooms.IsChanging)
            {
                _pendingCamp = null;
                TravelTo(to.X, to.Y);
            }
            return;
        }
        if (_riding && (!_session.Connected || Environment.TickCount64 - _ridingHeardAt > 10000))
        {
            _context.Log("The caravan's ride is gone: out of the dark");
            EndDark();
        }
    }

    // Whether the caravan travel's confirm window stands in our game.
    private bool Confirming()
    {
        if (_confirmObject < 0)
            _confirmObject = Gm.AssetGetIndex("o_globalmap_cart_confirm_panel");
        return _confirmObject >= 0 && Game.CallBuiltin("instance_number", _confirmObject).AsInt > 0;
    }

    // Host: the travel told to everyone as it changes - 0 arranging (the reach shows around us), 1 riding (the dark
    // for those in the reach), 2 over. Only the host moves the caravan, so only its word goes out.
    private void Tell(byte phase)
    {
        if (_session.Mode != Session.SessionMode.Host || !Ready || !Gm.InGame)
            return;
        if (phase == CaravanRidePacket.Over)
        {
            if (_phase == 0)
                return;
            _phase = 0;
            _session.Send(new CaravanRidePacket("", 0, 0, phase));
            return;
        }
        if (phase == _phase || OurPlayer.State() is not { } state)
            return;
        _phase = phase;
        _saidAt = Environment.TickCount64;
        _session.Send(new CaravanRidePacket(state.Place, state.CellX, state.CellY, phase));
    }

    // The host's travel, as it changes: the reach shows around them while they arrange it or ride, and the ride takes
    // whoever stands within it into the dark, out of it at the camp the move brings them to (ReceiveMoved).
    private void ReceiveRide(RemotePlayer from, CaravanRidePacket packet)
    {
        if (_session.Mode != Session.SessionMode.Client || from.Slot != 0)
            return;
        if (packet.Phase == CaravanRidePacket.Over)
        {
            _reach = null;
            // (The arrival still to come out of the dark for: kept till it does.)
            if (_riding && _pendingCamp == null)
            {
                _context.Log("The caravan's ride is over: out of the dark");
                EndDark();
            }
            return;
        }
        _reach = (packet.Place, new Cell(packet.CellX, packet.CellY));
        if (packet.Phase != CaravanRidePacket.Riding)
            return;
        if (_riding)
        {
            _ridingHeardAt = Environment.TickCount64;
            return;
        }
        if (!Ready || !Gm.InGame || Rooms.IsChanging
            || OurPlayer.Place is not { } place || place != packet.Place
            || OurPlayer.State() is not { } state
            || state.Cell.DistanceTo(new Cell(packet.CellX, packet.CellY)) > CartRide.Reach)
            return;
        _context.Log($"{from.Name} rides with the caravan: riding along in the dark");
        _riding = true;
        _ridingHeardAt = Environment.TickCount64;
        Blackout.Show(_texts.Get("caravan.ride", from.Name));
    }

    // (Out of the dark, the ride's arrival taken us, or its word stopped.)
    private void EndDark()
    {
        if (!_riding)
            return;
        _riding = false;
        Blackout.Hide();
    }

    // Client: a move heard while our own room change was under way - the camp to come out at, taken once it's done
    // (the dark kept till then; let go after a while if it never is).
    private (int X, int Y)? _pendingCamp;
    private int _pendingFrames;

    // The caravan's moved: if we're at its old camp - on that tile, outdoors, on the surface - we go with it, to the new
    // camp (the game puts a player arriving "by caravan" at it).
    private void ReceiveMoved(RemotePlayer from, CaravanMovedPacket packet)
    {
        if (_session.Mode != Session.SessionMode.Client || from.Slot != 0 || !Ready || Caravan() is not { } caravan)
            return;
        // (The tile it came to is built again there - the camp with it: the host's own game does this when the caravan
        // moves (scr_caravanPositionSet), and a client that has been there already has the tile as it was without the
        // caravan - the wild animals with it, and no camp at all. The tile is reset before the place is set, as the
        // host's own game does it.)
        Game.CallScript("scr_globaltile_reset", default, packet.ToX, packet.ToY);
        // (Where it is now, at once: the new tile's camp is built from it as we arrive.)
        caravan["gridX"] = packet.ToX;
        caravan["gridY"] = packet.ToY;
        if (_reach != null)
        {
            // (A ride under way: only those within its reach come along - and they were in it when it started, at
            // the camp by it, so the camp's tile is no question.)
            if (!_riding)
                return;
        }
        else
        {
            // (No ride's word: at its old camp - on that tile, on the surface. Not by the room: a field's players
            // stand in the field's own room, not the one the game keeps the tile under, and asking for the tile's
            // left everyone behind.)
            bool atCamp = Gm.InGame && !Rooms.IsChanging
                && Game.Global["playerGridX"].AsInt == packet.FromX && Game.Global["playerGridY"].AsInt == packet.FromY
                && Game.Global["floor_counter"] is { Kind: GmKind.Real } floor && floor.AsReal == 0;
            if (!atCamp)
                return;
        }
        if (!Gm.InGame || Rooms.IsChanging)
        {
            _pendingCamp = (packet.ToX, packet.ToY);
            _pendingFrames = 0;
            _context.Log($"Caravan moved {packet.FromX},{packet.FromY} -> {packet.ToX},{packet.ToY}: coming out once our room change is done");
            return;
        }
        TravelTo(packet.ToX, packet.ToY);
    }

    // To the new camp: the dark let go, our grid there, and the room changed as the host's arrival does it (the game
    // puts us at the camp's starter, "caravan").
    private void TravelTo(int toX, int toY)
    {
        EndDark();
        Game.Global["playerGridX"] = toX;
        Game.Global["playerGridY"] = toY;
        Game.Global["position_tag"] = "caravan";
        using GmArray events = GmArray.From(new GmValue[] { 4 });
        if (Game.CallScript("scr_smoothRoomChange", default, Game.CallScript("scr_globaltile_get_room", default, toX, toY), events)
            is { Kind: GmKind.Real } changer && changer.AsInt == -4)
            _context.Log("Caravan moved, but our room change was refused (another under way): staying");
        Game.CallScript("scr_actionsLogAddMessage", default, $"You travel with the caravan.");
        _context.Log($"Caravan moved to {toX},{toY}: we go with it");
    }
}
