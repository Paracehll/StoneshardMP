using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Net;

// A world-map tile uncovered (scr_globalmapFogUpdate: the tile entered, and the fog around it).
[assembly: HookScript(nameof(Scripts.scr_globalmapFogUpdate))]
// Tiles put on the paper map (scr_globalmapPaperUpdateArray: a map read, a region, the tiles walked - every way comes here).
[assembly: HookScript(nameof(Scripts.scr_globalmapPaperUpdateArray))]

namespace StoneshardMP.Features.World;

// The world map's explored land is everyone's: a tile one player uncovers (scr_globalmapFogUpdate - entering it) is
// uncovered in the others' games too, by the game's own call there (the fog around it, mountains, the caravan's paths,
// points of interest - no discovery XP: that's scr_glmap_openLocation's, shared on its own as the tile's isOpen). And
// whenever someone comes into the world, each game sends all it has uncovered, so what each player explored before
// they played together is put together too (#46).
// The paper map the same way (global.globalmapPaperGrid: what the world map draws as charted - a map read, a region a
// quest shows, the land walked): a client reading a map charted it for itself only, and the host had to read one to
// share it, then load again (#77, #62). Points of interest complete the exploration: QuestSync shares their isOpen and
// rumour fields as they change, and WorldSync's copy for a newcomer includes every saved tile, so their existing
// discoveries and rumours arrive with it rather than needing a second, competing snapshot here.
// The game uncovers a tile as its room loads - o_controller's create, among the room's first instances, calls
// scr_globalmapFogUpdate for the cell walked into - a moment the player instance isn't there yet (SharedWorld's tile
// words met the same moment: TileApply). So a tile this game uncovers is collected on the shared session and the
// world's map alone, not the player's presence, and what's queued waits for the room rather than being dropped in
// the moment between; and another game's tiles arriving while ours is in that moment are kept too, and put on the
// map once it is - a sender sends what it uncovered once, and a drop was a gap for good (the others' maps only ever
// caught up when someone came or went, the whole grid sent anew then).
// And whenever the world map is opened here - the map button's, the journal's, a cutscene's (o_globalmap open, watched
// for its opening as WorldMapPlayers watches it for its marks) - the whole of our explored map, fog and paper, goes to
// the others as one packet to check against: each side puts on what the other has and it lacks, so a gap a dropped
// moment left is filled then and there; and the host answers with its own whole map to the one who asked - every delta
// its destination, everyone's exploration put together - so the opener's map is completed with all of it too, not just
// the asker's. Merging only adds: a tile already uncovered or charted is left be, and nothing comes back from the
// others to us but their grids.
public sealed class MapFogSync
{
    // (Who's in the world looked at this often - and what we've just uncovered sent at most this often.)
    private const int Interval = 30;
    // (The world map's being open looked for this often - an opening is a player's pace, not a frame's.)
    private const int OpenPoll = 10;
    // (Another's tiles kept for a game not up to take them - its room loading: kept past this many and they're
    // dropped, with the word. More than a world's tiles kept means the game isn't coming to take them.)
    private const int PendingCap = 32 * 1024;
    private readonly ModContext _context;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    private readonly List<ushort> _uncovered = new();
    private readonly List<ushort> _charted = new();
    // (Another's world-map tiles that came before our game could take them - a room loading, the player instance a
    // moment away: put on the map once it is. The paper map's kept the same way, below.)
    private readonly List<ushort> _pendingFog = new();
    private RemotePlayer? _pendingFogFrom;
    // (Another's paper map that came before ours was made: put on it once it is.)
    private readonly List<ushort> _pendingPaper = new();
    private RemotePlayer? _pendingFrom;
    private string _present = "";
    private int _frame;
    // (The world map open on our screen at the last look (PollOpen): an opening - the look turning closed to open -
    // is what sends our whole map for the others to check against.)
    private bool _mapOpen;
    // (Uncovering what another sent: not sent back.)
    private bool _applying;

    public MapFogSync(ModContext context, Session session, Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _inSharedWorld = inSharedWorld;
        session.On<MapFogPacket>(Receive);
        session.On<MapSyncPacket>(ReceiveSync);
        Scripts.scr_globalmapFogUpdate.Before(context, call =>
        {
            if (!_applying && Collecting("globalmapFogGrid") && call.Args.Length >= 2 && call.Args[0].Kind == GmKind.Real
                && call.Args[1].Kind == GmKind.Real && Fog(call.Args[0].AsInt, call.Args[1].AsInt) == 0)
            {
                _uncovered.Add((ushort)call.Args[0].AsInt);
                _uncovered.Add((ushort)call.Args[1].AsInt);
            }
            return false;
        });
        Scripts.scr_globalmapPaperUpdateArray.Before(context, call =>
        {
            if (_applying || !Collecting("globalmapPaperGrid") || call.Args.Length < 1 || call.Args[0].AsArray is not { } tiles)
                return false;
            using (tiles)
                for (int i = 0; i + 1 < tiles.Length; i += 2)
                    if (tiles[i].Kind == GmKind.Real && tiles[i + 1].Kind == GmKind.Real
                        && Paper(tiles[i].AsInt, tiles[i + 1].AsInt) == 0)
                    {
                        _charted.Add((ushort)tiles[i].AsInt);
                        _charted.Add((ushort)tiles[i + 1].AsInt);
                    }
            return false;
        });
    }

    // Whether our game can put tiles on its maps now: connected, in the shared world, and the player there.
    private bool Ready => _session.Connected && _inSharedWorld() && Gm.InGame && Gm.InstanceExists(GameObjectId.o_player);

    // Whether a tile our game uncovers is worth telling the others: in the shared world (not the menu, not a client
    // making its character), with the grid it uncovers in made - the world's loaded. Not the player's presence: the
    // room's own fog call runs as the room loads, before the player is there (above).
    private bool Collecting(string grid)
        => _session.Connected && _inSharedWorld() && !Gm.InMainMenu && !Game.Global[grid].IsUndefined;

    public void Clear()
    {
        _uncovered.Clear();
        _charted.Clear();
        _pendingFog.Clear();
        _pendingFogFrom = null;
        _pendingPaper.Clear();
        _pendingFrom = null;
        _present = "";
        _mapOpen = false;
    }

    public void Tick()
    {
        ++_frame;
        // (The world map open here, watched for its opening - looked for often, said once per opening (PollOpen).)
        if (_frame % OpenPoll == 0)
            PollOpen();
        if (_frame % Interval != 0)
            return;
        // (Out of the shared world - gone, on the menu, a client making its character: what's queued is of the world
        // we left, dropped.)
        if (!_session.Connected || !_inSharedWorld() || Gm.InMainMenu)
            Clear();
        // (A room is loading - the player instance a moment away, the maps not up to take tiles: what's queued waits
        // for the room, and goes on its first tick after.)
        else if (Ready)
        {
            // (Another's tiles kept for this loading room, put on now.)
            if (_pendingFog.Count > 0 && _pendingFogFrom != null)
            {
                ushort[] pending = _pendingFog.ToArray();
                _pendingFog.Clear();
                ApplyFog(_pendingFogFrom, pending);
            }
            if (_pendingPaper.Count > 0 && _pendingFrom != null && PaperReady())
            {
                ushort[] pending = _pendingPaper.ToArray();
                _pendingPaper.Clear();
                Chart(_pendingFrom, pending);
            }
            // (Someone's come into the world: all of ours, for them.)
            string present = string.Join(",", _session.Players.Where(p => p.State != null).Select(p => p.Slot).OrderBy(s => s));
            if (present != _present)
            {
                _present = present;
                _uncovered.Clear();
                _charted.Clear();
                if (present.Length > 0 && All("scr_globalmapFogSave", "globalmapFogString") is { Length: > 0 } all)
                    _session.Send(new MapFogPacket(all));
                if (present.Length > 0 && All("scr_globalmapPaperSave", "globalmapPaperString") is { Length: > 0 } paper)
                    _session.Send(new MapFogPacket(paper, Paper: true));
            }
            else
            {
                if (_uncovered.Count > 0)
                {
                    if (present.Length > 0)
                        _session.Send(new MapFogPacket(_uncovered.ToArray()));
                    _uncovered.Clear();
                }
                if (_charted.Count > 0)
                {
                    if (present.Length > 0)
                        _session.Send(new MapFogPacket(_charted.ToArray(), Paper: true));
                    _charted.Clear();
                }
            }
        }
    }

    // The world map open on our screen (o_globalmap, fullscreen) - the button's opening, the journal's, a cutscene's
    // (a cart ride's) alike: every way in ends here, so this is watched, not hooked, the way WorldMapPlayers watches
    // it for its marks. An opening is an edge: open, our whole map goes once; kept open, nothing more is said.
    private void PollOpen()
    {
        bool open = false;
        if (!Gm.InMainMenu)
        {
            Instance map = Instances.All(GameObjectId.o_globalmap).FirstOrDefault();
            open = map.Exists && map.Get("fullscreen").AsBool;
        }
        if (open && !_mapOpen)
            SyncMap();
        _mapOpen = open;
    }

    // Our whole explored map - fog and paper, the game's own saved forms of the grids - to the others, so a gap a
    // dropped moment left on their maps is filled now, each checking against the other. Not the room's readiness:
    // the grids are the world's, not the player's, and a cutscene's opening runs mid-load like everything else here.
    private void SyncMap()
    {
        if (!_session.Connected || !_inSharedWorld() || Gm.InMainMenu || !WorldMap.Available)
            return;
        ushort[] fog = All("scr_globalmapFogSave", "globalmapFogString");
        ushort[] paper = All("scr_globalmapPaperSave", "globalmapPaperString");
        if (fog.Length == 0 && paper.Length == 0)
            return;
        _session.Send(new MapSyncPacket(fog, paper));
        _context.Log($"world map opened: {fog.Length / 2} uncovered and {paper.Length / 2} charted tile(s) sent for the others to check against");
    }

    private void Receive(RemotePlayer from, MapFogPacket packet)
    {
        if (packet.Paper)
        {
            // (Our game not up to take them - a room loading, the player instance a moment away: kept for it, rather
            // than dropped. The paper map's own not-made wait is Chart's.)
            if (!Ready)
            {
                _pendingFrom = from;
                Keep(_pendingPaper, from, packet.Cells);
                return;
            }
            Chart(from, packet.Cells);
            return;
        }
        if (!Ready)
        {
            _pendingFogFrom = from;
            Keep(_pendingFog, from, packet.Cells);
            return;
        }
        ApplyFog(from, packet.Cells);
    }

    // A player's map opened: their whole explored map, ours checked against it - what theirs has and ours lacks goes
    // on (the same room-loading-kept way as a delta's tiles), and the host answers with its own whole map: every
    // delta's destination, everyone's exploration put together, so the opener is completed with all of it too.
    private void ReceiveSync(RemotePlayer from, MapSyncPacket packet)
    {
        _context.Log($"{from.Name} opened their map: {packet.Fog.Length / 2} uncovered, {packet.Paper.Length / 2} charted tile(s) on their side");
        if (packet.Fog.Length > 0)
        {
            // (Our game not up to take them - a room loading, the player instance a moment away: kept for it, rather
            // than dropped, as MapFogPacket's are.)
            if (!Ready)
            {
                _pendingFogFrom = from;
                Keep(_pendingFog, from, packet.Fog);
            }
            else
                ApplyFog(from, packet.Fog);
        }
        if (packet.Paper.Length > 0)
        {
            if (!Ready)
            {
                _pendingFrom = from;
                Keep(_pendingPaper, from, packet.Paper);
            }
            else
                Chart(from, packet.Paper);
        }
        // (Only the host answers: its grid is everyone's put together, and an answer from a client would be a subset
        // of it - and an answer answered, round and round.)
        if (_session.Mode == Session.SessionMode.Host)
            AnswerSync(from);
    }

    // The host's answer to a map opening: our whole map to the one who asked - read off the grids as they are (the
    // game's own saved forms; reading changes nothing in the game), whether or not our room is up to take tiles:
    // what their maps lack is answered now, not when the room finishes loading.
    private void AnswerSync(RemotePlayer from)
    {
        if (Gm.InMainMenu || !WorldMap.Available)
            return;
        ushort[] fog = All("scr_globalmapFogSave", "globalmapFogString");
        ushort[] paper = All("scr_globalmapPaperSave", "globalmapPaperString");
        _session.Send(new MapSyncPacket(fog, paper), from.Slot);
        _context.Log($"{from.Name}'s map opening answered: our {fog.Length / 2} uncovered and {paper.Length / 2} charted tile(s) sent back");
    }

    // Another's tiles kept for a game not up to take them now: past the cap they're dropped - more than a world's
    // tiles kept means the game isn't coming to take them, and the others' next whole send has them anyway.
    private void Keep(List<ushort> kept, RemotePlayer from, ushort[] cells)
    {
        kept.AddRange(cells);
        if (kept.Count > PendingCap)
        {
            kept.Clear();
            _context.Log($"{from.Name}'s world-map tiles couldn't be kept - too many while our game was loading, dropped");
        }
        else
            _context.Log($"{from.Name}'s world-map tiles: {cells.Length / 2} kept for our room loading");
    }

    // Another's uncovered tiles put on our map: the ones we haven't uncovered, by the game's own call (the fog around
    // each, mountains, the caravan's paths, points of interest - and our map's redraw with them).
    private void ApplyFog(RemotePlayer from, ushort[] cells)
    {
        int uncovered = 0;
        _applying = true;
        try
        {
            for (int i = 0; i + 1 < cells.Length; i += 2)
            {
                int x = cells[i], y = cells[i + 1];
                if (Fog(x, y) != 0)
                    continue;
                Game.CallScript("scr_globalmapFogUpdate", default, x, y);
                uncovered++;
            }
        }
        // (The game's script stopping on a tile - an SEHException - mustn't drop the rest with it.)
        catch (Exception e) when (e is System.Runtime.InteropServices.SEHException or InvalidOperationException)
        {
            _context.Log($"{from.Name}'s world map: {uncovered} of {cells.Length / 2} tile(s) uncovered here before the game stopped ({e.GetType().Name})");
            return;
        }
        finally { _applying = false; }
        if (uncovered > 0)
            _context.Log($"{from.Name}'s world map: {uncovered} tile(s) uncovered here");
    }

    // Another's paper map put on ours: the tiles we haven't charted, by the game's own call, in one go (it redraws the
    // map once).
    private void Chart(RemotePlayer from, ushort[] cells)
    {
        var tiles = new List<GmValue>();
        for (int i = 0; i + 1 < cells.Length; i += 2)
            if (Paper(cells[i], cells[i + 1]) == 0)
            {
                tiles.Add(cells[i]);
                tiles.Add(cells[i + 1]);
            }
        if (tiles.Count == 0)
            return;
        // (Our paper map isn't made yet - just joined, the world map not drawn once: kept, and put on it once it is.)
        if (!PaperReady())
        {
            _pendingFrom = from;
            _pendingPaper.AddRange(cells);
            return;
        }
        _applying = true;
        try
        {
            using GmArray array = GmArray.From(tiles.ToArray());
            // Not the map button's user event: another player's tiles must not open or recenter our map. That event also
            // did room/save work synchronously here, and could reach a drop whose item data wasn't ready to be read.
            Game.CallScript("scr_globalmapPaperUpdateArray", default, array, false);
        }
        // (The game's script stopping on the tiles - an SEHException - mustn't drop the packet's handling with it.)
        catch (Exception e) when (e is System.Runtime.InteropServices.SEHException or InvalidOperationException)
        {
            _context.Log($"{from.Name}'s paper map: {tiles.Count / 2} tile(s) couldn't be charted here ({e.GetType().Name})");
            return;
        }
        finally { _applying = false; }
        _context.Log($"{from.Name}'s paper map: {tiles.Count / 2} tile(s) charted here");
    }

    private static bool PaperReady()
    {
        try
        {
            return Game.CallScript("scr_globalmapPaperExists", default).AsBool;
        }
        catch (System.Runtime.InteropServices.SEHException)
        {
            return false;
        }
    }

    // A tile's fog: 0 covered, 1 uncovered (-4: no world map).
    private static double Fog(int x, int y) => Game.CallScript("scr_globalmapFogGet", default, x, y).AsReal;

    // A tile on the paper map: 0 not charted, 1 charted.
    private static double Paper(int x, int y) => Game.CallScript("scr_globalmapPaperGet", default, x, y).AsReal;

    // Every tile we've uncovered (or charted): the game's own saved form of the grid (scr_globalmapFogSave,
    // scr_globalmapPaperSave: a digit a tile, column by column), read in one call.
    private static ushort[] All(string save, string saved)
    {
        int width = Game.Global["worldWidth"].AsInt, height = Game.Global["worldHeight"].AsInt;
        if (width <= 0 || height <= 0)
            return Array.Empty<ushort>();
        Game.CallScript(save, default);
        string fog = Game.Global[saved].AsString;
        var cells = new List<ushort>();
        for (int i = 0; i < fog.Length && i < width * height; i++)
            if (fog[i] == '1')
            {
                cells.Add((ushort)(i / height));
                cells.Add((ushort)(i % height));
            }
        return cells.ToArray();
    }
}