using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Menu;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Map;

// The players on the world map. Their ordinary state streams already say which world cell they're in (the "@x_y"
// on PlayerState.Place), so this needs no position packet of its own. One icon per world cell with players on it:
// the others' are the mod's own hover marks, made by the game's scr_globalmapMarkCreate; ours is the game's own
// player mark, made at map open where we stand (the travel cutscene finds it there, so the game keeps it and the
// mod borrows it - the plate over it draws from its own Draw, the hook in the constructor). A cell several players
// share keeps the one icon - its nameplate counts them ("x3"; for ours "You + 2"), and the mark's own hover window
// lists their names, one to a line, ours first. Names use the same settings as the nameplates over characters; in
// On Hover mode the hover window is the only place a name shows.
public sealed class WorldMapPlayers
{
    // A state this old means the player has left the world (or stopped being heard from), not merely crossed a cell.
    private const long StaleMs = 3000;
    private const int Interval = 5;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    private readonly MpSettings _settings;
    private readonly ModLocalization _texts;
    private readonly WorldMapPlayerMark _object;
    // One mark to a world cell: the key is the cell, not the player, so players sharing a cell share one icon.
    private readonly Dictionary<(int X, int Y), Instance> _marks = new();
    private readonly List<Instance> _playerMarks = new();
    private readonly int _playerSprite;
    private double _scale = -1;
    private int _frame;

    public WorldMapPlayers(ModContext context, Session session, MpSettings settings, ModLocalization texts,
        Func<bool> inSharedWorld)
    {
        _session = session;
        _settings = settings;
        _texts = texts;
        _inSharedWorld = inSharedWorld;
        _playerSprite = Gm.AssetGetIndex("s_glmap_mark_Player");
        _object = new WorldMapPlayerMark(this);
        context.Objects.Add(_object);
        // Our own mark's nameplate draws with the mark's own Draw - the game's one (gml_Object_o_globalmapMark_Draw_0,
        // what the mod's marks inherit and draw before theirs too). It runs for every mark on the map; ours to draw is
        // the exact hover mark we've set "mp_name" on below (the game's own player mark - the mod's marks are children
        // of that object, and draw their plates in WorldMapPlayerMark.OnDraw).
        context.OnCode("gml_Object_o_globalmapMark_Draw_0", after: (self, _) =>
        {
            if (self.Get("object_index").AsInt == (int)GameObjectId.o_globalmapMarkHover
                && self.Get("sprite_index").AsInt == _playerSprite)
                DrawTint(self);
            if (!self["mp_name"].IsUndefined)
            {
                if (self.Get("object_index").AsInt == (int)GameObjectId.o_globalmapMarkHover)
                    DrawName(self);
                return;
            }
            double x = self.Get("x").AsReal;
            double y = self.Get("y").AsReal;
            foreach (Instance player in _playerMarks)
            {
                if (player.Exists
                    && Math.Abs(player.Get("x").AsReal + _settings.NameplateOffsetX.Value - x) < 80
                    && Math.Abs(player.Get("y").AsReal - 12 + _settings.NameplateOffsetY.Value - y) < 50)
                    DrawName(player);
            }
        });
    }

    public void Clear()
    {
        foreach (var cell in _marks.Keys.ToArray())
            Remove(cell);
        _scale = -1;
    }

    public void Tick()
    {
        if (++_frame % Interval != 0)
        {
            ArrangePlayerMarks();
            return;
        }
        Instance map = Instances.All(GameObjectId.o_globalmap).FirstOrDefault();
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame || !WorldMap.Available || !map.Exists
            || _object.Index < 0)
        {
            Clear();
            return;
        }

        MakeHoverable();
        double scale = map.Get("mapScale").AsReal;
        bool rescale = scale != _scale;
        _scale = scale;
        var wanted = Wanted();
        foreach (var cell in _marks.Keys.ToArray())
            if (!wanted.Any(entry => entry.X == cell.X && entry.Y == cell.Y) || !_marks[cell].Exists)
                Remove(cell);

        bool layout = false;
        foreach (var (names, self, x, y) in wanted)
        {
            string hover = string.Join("\n", names);
            if (self)
            {
                // Our cell: the game's own player mark is the icon, whoever shares it with us. Its hover window takes
                // the whole group, "You" first; its nameplate says "You", or "You + 2" with two players beside us.
                AdoptOwn(names.Count > 1 ? _texts.Get("map.youPlus", names.Count - 1) : _texts.Get("map.you"),
                    hover, x, y, scale, ref layout);
                continue;
            }
            // Whoever shares the cell shares the one icon: the hover window carries their names, one to a line (slot
            // order, the same in every game), and the nameplate counts them - a lone player keeps their name.
            string plate = names.Count > 1 ? $"x{names.Count}" : names[0];
            if (!_marks.TryGetValue((x, y), out Instance mark))
            {
                mark = Instance.Of(Game.CallScript("scr_globalmapMarkCreate", default, _object.Index,
                    Gm.AssetGetIndex("s_glmap_mark_Player"), 0, x, y, 26, 26)).Persist();
                if (mark.IsNone)
                    continue;
                _marks[(x, y)] = mark;
                mark["mp_name"] = plate;
                mark["simpleHoverText"] = hover;
                layout = true;
            }
            else
            {
                GmValue hoverText = mark.Get("simpleHoverText");
                if (mark.Get("mp_name").AsString != plate || hoverText.IsUndefined || hoverText.AsString != hover)
                {
                    mark["mp_name"] = plate;
                    mark["simpleHoverText"] = hover;
                }
            }
            // The map's own depth pass knows its native hover objects, but not this child of one. Keep ours with the
            // local player's and caravan's markers, including after the map moves between a journal and fullscreen.
            mark["depth"] = map.Get("depth").AsReal - 8;
            if (layout || rescale || mark.Get("gridX").AsInt != x || mark.Get("gridY").AsInt != y)
            {
                mark["gridX"] = x;
                mark["gridY"] = y;
                Game.CallScript("scr_guiLayoutOffsetUpdate", default, mark, (x * 52 + 26) * scale,
                    (y * 52 + 26) * scale, false);
                layout = true;
            }
        }
        if (layout || rescale)
        {
            GmValue container = map.Get("marksContainer");
            Game.CallScript("scr_guiContainerRebuild", default, container);
            Game.CallScript("scr_guiContainerUpdate", default, container);
        }
        ArrangePlayerMarks();
    }

    // The map's interactives accept native hover marks by exact object index. Add our child too; their hover event
    // already accepts descendants of o_globalmapMarkHover, so the usual hover window then works unchanged.
    private void MakeHoverable()
    {
        foreach (Instance interactive in Instances.All(GameObjectId.o_globalmapInteractiveBase))
        {
            using GmArray? marks = interactive.Get("interactiveMarksArray").AsArray;
            if (marks != null && marks.All(value => value.AsInt != _object.Index))
                marks.Push(_object.Index);
        }
    }

    // One entry per world cell with players on it: their names with it (the others in slot order - the same in every
    // game), ourselves first when the map knows our cell, and whether we're among them (our cell's icon is the game's
    // own mark, not one of ours). The cells are ordered so the marks' layout is said the same way each time.
    private List<(List<string> Names, bool Self, int X, int Y)> Wanted()
    {
        var groups = new Dictionary<(int X, int Y), List<string>>();
        var ours = new HashSet<(int X, int Y)>();
        long now = Environment.TickCount64;
        if (Cell(OurPlayer.State()?.Place, out int myX, out int myY))
        {
            groups[(myX, myY)] = new List<string> { _texts.Get("map.you") };
            ours.Add((myX, myY));
        }
        foreach (RemotePlayer player in _session.Players.OrderBy(player => player.Slot))
        {
            if (now - player.StateAt >= StaleMs || !Cell(player.State?.Place, out int x, out int y))
                continue;
            if (!groups.TryGetValue((x, y), out var names))
                groups[(x, y)] = names = new List<string>();
            names.Add(player.Name);
        }
        return groups.OrderBy(group => group.Key.X).ThenBy(group => group.Key.Y)
            .Select(group => (group.Value, ours.Contains(group.Key), group.Key.X, group.Key.Y)).ToList();
    }

    // Our cell's icon is the game's own player mark, made at map open where we stand: its hover window takes the
    // group's names, its nameplate goes over it from its own Draw (the constructor's hook, reading "mp_name"), and
    // it's kept on our cell - the game made it where we stood at open, said again here in case we've moved since.
    private void AdoptOwn(string plate, string hover, int x, int y, double scale, ref bool layout)
    {
        Instance own = OwnMark();
        if (own.IsNone || !own.Exists)
            return;
        own["mp_name"] = plate;
        own["simpleHoverText"] = hover;
        if (own.Get("gridX").AsInt != x || own.Get("gridY").AsInt != y)
        {
            own["gridX"] = x;
            own["gridY"] = y;
            Game.CallScript("scr_guiLayoutOffsetUpdate", default, own, (x * 52 + 26) * scale,
                (y * 52 + 26) * scale, false);
            layout = true;
        }
    }

    // The game's own player mark: one of the map's exact hover marks (o_globalmapMarkHover - the mod's own marks are
    // children of it, another object_index) wearing the player sprite. The caravan's and the tasks' wear their own.
    private Instance OwnMark()
    {
        int hover = (int)GameObjectId.o_globalmapMarkHover;
        int sprite = Gm.AssetGetIndex("s_glmap_mark_Player");
        foreach (Instance mark in Instances.All(GameObjectId.o_globalmapMarkHover))
            if (mark.Exists && mark.Get("object_index").AsInt == hover && mark.Get("sprite_index").AsInt == sprite)
                return mark;
        return default;
    }

    private void ArrangePlayerMarks()
    {
        _playerMarks.Clear();
        if (!_session.Connected || !_inSharedWorld() || !Gm.InGame)
            return;

        Instance map = Instances.All(GameObjectId.o_globalmap).FirstOrDefault();
        if (!map.Exists)
            return;

        int sprite = Gm.AssetGetIndex("s_glmap_mark_Player");
        double bottom = double.MinValue;

        foreach (Instance mark in Instances.All(GameObjectId.o_globalmapMarkHover))
        {
            if (!mark.Exists)
                continue;
            if (mark.Get("sprite_index").AsInt == sprite)
                _playerMarks.Add(mark);
            else
                bottom = Math.Max(bottom, mark.Get("depth").AsReal);   // 其他標記中最下層的 depth
        }

        if (bottom == double.MinValue)
            return;

        // 比其他標記低一點，但仍要在地圖本身之上
        double depth = Math.Min(bottom + 0.5, map.Get("depth").AsReal - 0.5);
        foreach (Instance player in _playerMarks)
        {
            Instance target = player;
            target["depth"] = depth;
        }
    }

    private static bool Cell(string? place, out int x, out int y)
    {
        x = y = 0;
        if (place == null)
            return false;
        int at = place.LastIndexOf('@');
        int separator = place.IndexOf('_', at + 1);
        if (at < 0 || separator < 0
            || !int.TryParse(place.AsSpan(at + 1, separator - at - 1), NumberStyles.Integer, CultureInfo.InvariantCulture, out x)
            || !int.TryParse(place.AsSpan(separator + 1), NumberStyles.Integer, CultureInfo.InvariantCulture, out y))
            return false;
        return x >= 0 && y >= 0 && x < WorldMap.Width && y < WorldMap.Height;
    }

    private void Remove((int X, int Y) cell)
    {
        if (!_marks.Remove(cell, out Instance mark))
            return;
        if (!mark.IsNone && mark.Exists)
            mark.Destroy();
    }

    // The player marker tinted, drawn over its vanilla pass: the mark's inherited Draw gives the sprite the game's
    // own white (scr_drawSpriteClipped's colour argument, which it never passes), so the chosen colour goes over it -
    // the same clipped draw again, in the mark's colour. White (the default) skips the second pass entirely.
    internal void DrawTint(Instance mark)
    {
        int color = _settings.MapPlayerMarkerColor.Value;
        if (color == 0xFFFFFF)
            return;
        Scripts.scr_drawSpriteClipped.Call(null, mark.Get("sprite_index").AsInt, mark.Get("image_index").AsInt,
            mark.Get("x").AsReal, mark.Get("y").AsReal, mark.Get("guiVisibleAreaBorderLeft").AsReal,
            mark.Get("guiVisibleAreaBorderTop").AsReal, mark.Get("guiVisibleAreaBorderRight").AsReal,
            mark.Get("guiVisibleAreaBorderBottom").AsReal, mark.Get("image_xscale").AsReal,
            mark.Get("image_yscale").AsReal, ColorSetting.GameColour(color), 1);
    }

    // WorldMapPlayerMark's Draw, after the inherited clipped sprite. These are the map GUI's world-pass coordinates,
    // not screen coordinates: drawing here keeps the name on its mark through the map's journal/fullscreen layouts.
    internal void DrawName(Instance mark)
    {
        if (!_settings.ShowNames.Value || (NameplateMode)_settings.NameplateEnabled.Value != NameplateMode.Always)
            return;
        // Its name, if it has one yet: a mark is drawn before any name is put on it (our own, before we've a map
        // cell to say), and AsString of an undefined value is the word "undefined" - no name to draw. The plate
        // stays hidden till one is (each mark's is set as its cell is arranged).
        GmValue named = mark.Get("mp_name");
        if (named.Kind != GmKind.String || named.AsString.Length == 0)
            return;
        string plate = named.AsString;
        double size = _settings.NameplateSize.Value;
        double x = mark.Get("x").AsReal + _settings.NameplateOffsetX.Value;
        double y = mark.Get("y").AsReal - 12 + _settings.NameplateOffsetY.Value;
        double left = mark.Get("guiVisibleAreaBorderLeft").AsReal;
        double right = mark.Get("guiVisibleAreaBorderRight").AsReal;
        double top = mark.Get("guiVisibleAreaBorderTop").AsReal;
        double bottom = mark.Get("guiVisibleAreaBorderBottom").AsReal;
        // The sprite is clipped by its parent Draw. Don't leave a name floating outside the map's visible area when
        // its marker has been panned out of it (especially the smaller map in the journal).
        if (x < left || x > right || y - 12 * size < top || y > bottom)
            return;
        Scripts.scr_drawText.Call(null, x, y, plate, ColorSetting.GameColour(_settings.NameplateColor.Value),
            Draw.AlignCenter, Draw.AlignBottom, Game.Global["f_dmg"], 0.5 * size,
            Math.Clamp(_settings.NameplateAlpha.Value, 0, 1));
    }
}
