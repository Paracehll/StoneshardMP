using System;
using System.Linq;
using System.Text.Json.Nodes;
using StoneForge;
using StoneshardMP.Features.Areas;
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

    public CaravanSync(ModContext context, Session session, AreaOwnership ownership, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        // (The camp saved as it's left: whether we were only following there.)
        context.OnCode("gml_Object_o_caravanSaver_Other_10", before: (_, _) =>
        {
            _campFollowed = _session.Mode == Session.SessionMode.Client && _ownership.Role == AreaRole.Follower;
            return false;
        });
        session.On<CaravanDataPacket>(ReceiveData);
        session.On<CaravanMovedPacket>(ReceiveMoved);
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
        bool atCamp = Gm.InGame && !Rooms.IsChanging
            && Game.Global["playerGridX"].AsInt == packet.FromX && Game.Global["playerGridY"].AsInt == packet.FromY
            && Game.Global["floor_counter"] is { Kind: GmKind.Real } floor && floor.AsReal == 0
            && Rooms.Current == Game.CallScript("scr_globaltile_get_room", default, packet.FromX, packet.FromY).AsInt;
        if (!atCamp)
            return;
        Game.Global["playerGridX"] = packet.ToX;
        Game.Global["playerGridY"] = packet.ToY;
        Game.Global["position_tag"] = "caravan";
        using GmArray events = GmArray.From(new GmValue[] { 4 });
        Game.CallScript("scr_smoothRoomChange", default, Game.CallScript("scr_globaltile_get_room", default, packet.ToX, packet.ToY), events);
        Game.CallScript("scr_actionsLogAddMessage", default, $"You travel with the caravan.");
        _context.Log($"Caravan moved {packet.FromX},{packet.FromY} -> {packet.ToX},{packet.ToY}: we were at its camp, and go with it");
    }
}
