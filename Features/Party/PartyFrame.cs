using System;
using System.Collections.Generic;
using System.Linq;
using System.Text.Json.Nodes;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Party;

// One player's frame (see PartyFrames).
internal sealed class PartyFrame : UIElement
{
    // (Their state older than this: they've gone quiet.)
    internal const long QuietMs = 5000;
    internal static readonly int Gold = Draw.Rgb(214, 186, 120), Grey = Draw.Rgb(140, 132, 120), Dark = Draw.Rgb(17, 16, 26),
        CombatRed = Draw.Rgb(230, 110, 80), Coma = Draw.Rgb(200, 90, 200), NeedleBack = Draw.Rgb(120, 90, 50),
        LowRed = Draw.Rgb(210, 50, 40), Dimmed = Draw.Rgb(64, 64, 64), CooldownGrey = Draw.Rgb(192, 192, 192);
    // Assets by name (heads, bars, effect icons), looked up once: -1 for none.
    private static readonly Dictionary<string, int> Assets = new();

    public PartyFrame(RemotePlayer player, ModLocalization texts, Func<double> scale, Func<bool> showEffects,
        Func<bool> showCooldowns, Func<string, Instance?> skillIcon, Action<RemotePlayer> onRightClick)
    {
        Player = player;
        _texts = texts;
        _scale = scale;
        _showEffects = showEffects;
        _showCooldowns = showCooldowns;
        _skillIcon = skillIcon;
        _onRightClick = onRightClick;
        Width = PartyFrames.FrameWidth;
        Height = PartyFrames.FrameHeight;
    }

    public RemotePlayer Player { get; }
    private readonly ModLocalization _texts;
    private readonly Func<double> _scale;
    // Whether their status effect icons draw (the "showPlayerStatusEffects" setting): the effects themselves
    // still come in their Party packet either way - only the drawing is theirs to turn off.
    private readonly Func<bool> _showEffects;
    // Whether their cooling skills' icons draw under the effects (the "showPlayerSkillCooldowns" setting), and
    // the icon instance for a skill (PartyFrames'): the game's own skill hover shows from it.
    private readonly Func<bool> _showCooldowns;
    private readonly Func<string, Instance?> _skillIcon;
    // The turns-left number's size, of the status icons' text (the overlay over the icons: none).
    private const double NumberScale = 0.7;
    // The skill hover shown for the icon under the mouse (the game's o_hoverSkill, made as the icon's own hover
    // would be), and the skill it is for - made once per hover, not a frame; and where its icon was last put.
    private Instance _hover;
    private string? _hoverSkill;
    private double _anchorX = double.NaN, _anchorY = double.NaN;
    // The status effect hover (the game's o_hoverBuff) shown for the icon under the mouse, its synthetic owner (a
    // plain c_abstract_states instance, filled from the effect's name - the game's own buff instance isn't ours
    // to have: only names travel) and the effect it is for.
    private Instance _buffHover, _buffOwner;
    private string? _hoverEffect;
    // As many cooling icons as two rows of six hold (the cooling row still wraps; the effects' row grows left).
    private const int MaxCooldownIcons = 12;
    private readonly Action<RemotePlayer> _onRightClick;

    protected override void OnUpdate(double deltaTime)
    {
        // Hovered: their level, whether they're fighting, and their ping (the host's to them, or ours to the host).
        var lines = new List<string> { Player.Name };
        if (Player.Party is { Level: > 0 } party)
            lines.Add(_texts.Get(party.InCombat ? "party.frame.levelCombat" : "party.frame.level", party.Level));
        if (Player.Ping >= 0)
            lines.Add(_texts.Get("party.frame.ping", Player.Ping));
        // (No word from them - no state at all, or an old one: the right-click menu that clears them (PartyFrames).)
        bool quiet = Player.State == null || Environment.TickCount64 - Player.StateAt > QuietMs;
        if (quiet)
            lines.Add(_texts.Get("party.frame.delete.hint"));
        Tooltip = string.Join("\n", lines);
        // Their cooling skills' icons: while the mouse rests on one, the game's own skill hover shows for it
        // (as the icon's would on the card); off them, it goes.
        var cooling = _showCooldowns() && Player.State != null ? Cooling() : new List<(string Name, float Kd)>();
        int rows = EffectsRows(Player.Party);
        double sc = _scale();
        int over = -1;
        for (int i = 0; i < cooling.Count && i < MaxCooldownIcons; i++)
        {
            var (cx, cy) = CooldownCenter(X, Y, sc, i, rows);
            if (Mouse.Over(cx - 7.5 * sc, cy - 7.5 * sc, 15 * sc, 15 * sc))
            {
                over = i;
                break;
            }
        }
        if (over >= 0)
            UpdateHover(cooling[over].Name, CooldownCenter(X, Y, sc, over, rows));
        else
            UpdateHover(null, default);
        // Their status effect icons, the same way: the game's own buff hover over the one under the mouse.
        string? overEffect = null;
        (double Cx, double Cy) effectAt = default;
        if (_showEffects() && Player.Party is { } shown)
            for (int i = 0; i < shown.Effects.Length; i++)
            {
                double cx = X - 9 * sc - i * 15 * sc, cy = Y + 12 * sc;
                if (EffectIcon(shown.Effects[i]) < 0 || !Mouse.Over(cx - 7.5 * sc, cy - 7.5 * sc, 15 * sc, 15 * sc))
                    continue;
                overEffect = shown.Effects[i];
                effectAt = (cx, cy);
                break;
            }
        UpdateBuffHover(overEffect, effectAt);
        // Right-click: their menu (Delete - PartyFrames). The screen's mouse routing is the left button's, so the
        // right one is asked here, while hovered (the frame over the mouse, nothing on top taking it).
        if (IsHovered && Mouse.Pressed(Mouse.Right))
            _onRightClick(Player);
    }

    protected override void OnDraw(double x, double y)
    {
        // Everything drawn at x, y with its offsets and sizes scaled by hand: this runner has no draw_set_transform
        // to set (the call stops the game's whole HUD pass), and the game's own text script takes a scale in hand.
        double s = _scale();
        double width = PartyFrames.FrameWidth * s, height = PartyFrames.FrameHeight * s;
        PlayerState? state = Player.State;
        PartyInfo? party = Player.Party;
        bool inWorld = state != null;
        bool quiet = inWorld && Environment.TickCount64 - Player.StateAt > QuietMs;
        bool dead = inWorld && state!.Health <= 0;
        bool coma = inWorld && party?.Unconscious == true;
        double maxHealth = 1, healthPart = 0;
        if (inWorld)
        {
            maxHealth = Math.Max(1, Math.Round(state!.MaxHealth * (party?.HealthCap ?? 100) / 100));
            healthPart = Math.Clamp(state.Health / maxHealth, 0, 1);
        }

        Draw.Frame(x, y, width, height);
        // (Low health, still standing: the frame pulses red.)
        if (inWorld && !dead && !quiet && healthPart < 0.3)
        {
            double pulse = 0.35 + 0.35 * Math.Sin(Environment.TickCount64 / 160.0);
            Draw.Rectangle(x + s, y + s, x + width - 2 * s, y + height - 2 * s, LowRed, pulse, outline: true);
            Draw.Rectangle(x + 2 * s, y + 2 * s, x + width - 3 * s, y + height - 3 * s, LowRed, pulse * 0.6, outline: true);
        }

        // Portrait: their head, in a dark inset.
        Draw.Rectangle(x + 4 * s, y + 4 * s, x + 35 * s, y + height - 5 * s, Dark);
        if (party is { Head.Length: > 0 } && Asset(party.Head + "_normal") is >= 0 and int head)
            Draw.SpriteExt(head, 0, x + 20 * s, y + 38 * s, s, s, colour: dead || coma || !inWorld || quiet ? Dimmed : Draw.White);

        // Name and level (or out cold).
        string name = Player.Name.Length > 14 ? Player.Name[..13] + "." : Player.Name;
        Text(x + 40 * s, y + 5 * s, name, party?.InCombat == true && inWorld ? CombatRed : Gold, Draw.AlignLeft, Draw.AlignTop, GameFont.Default, s);
        if (coma)
            Text(x + width - 30 * s, y + 5 * s, _texts.Get("party.frame.unconscious"), Coma, Draw.AlignRight, Draw.AlignTop, GameFont.Default, s);
        else if (party is { Level: > 0 })
            Text(x + width - 30 * s, y + 5 * s, "Lv " + party.Level, Grey, Draw.AlignRight, Draw.AlignTop, GameFont.Default, s);

        // Their status effects: the game's icons, half size, in a row to the left of the frame - no wrapping, the
        // row growing left as the effects do.
        if (_showEffects() && inWorld && party != null)
            for (int i = 0; i < party.Effects.Length; i++)
                if (EffectIcon(party.Effects[i]) is >= 0 and int icon)
                    Draw.SpriteExt(icon, 0, x - 9 * s - i * 15 * s, y + 12 * s, 0.5 * s, 0.5 * s);

        // Their skills still on cooldown, in the rows under the effects: the card's icons for them - the skill
        // frame, the skill's sprite greyed, no overlay, and the turns left in white over them (a count past
        // counting, 900+, white and bare) - at the same half size, in rows of six under the effects' row.
        if (_showCooldowns() && inWorld)
        {
            var cooling = Cooling();
            int rows = EffectsRows(party);
            int back = Asset("s_skillFrame");
            for (int i = 0; i < cooling.Count && i < MaxCooldownIcons; i++)
            {
                int sprite = SkillSprite(cooling[i].Name);
                if (sprite < 0)
                    continue;
                var (cx, cy) = CooldownCenter(x, y, s, i, rows);
                if (back >= 0)
                    Draw.SpriteExt(back, 0, cx, cy, 0.5 * s, 0.5 * s);
                float kd = cooling[i].Kd;
                Draw.SpriteExt(sprite, 0, cx, cy, 0.5 * s, 0.5 * s, 0, kd > 900 ? Draw.White : CooldownGrey);
                if (kd <= 900)
                    Text(cx, cy, Math.Round(kd).ToString(), Draw.White, Draw.AlignCenter, Draw.AlignMiddle, GameFont.Digits,
                        s * NumberScale);
            }
        }

        double barWidth = width - 70 * s;
        if (inWorld)
        {
            double maxEnergy = Math.Max(1, Math.Round(state!.MaxEnergy * (party?.EnergyCap ?? 100) / 100));
            Bar(x + 40 * s, y + 18 * s, barWidth, healthPart, s, "s_holdbar", "s_healthbar", $"{Math.Round(state.Health)}/{maxHealth}");
            Bar(x + 40 * s, y + 29 * s, barWidth, state.Energy / maxEnergy, s, "s_holdbar_mana", "s_hp_n", $"{Math.Round(state.Energy)}/{maxEnergy}");
            if (quiet)
                Text(x + 40 * s + barWidth / 2, y + 26 * s, _texts.Get("party.frame.noWord"), Grey, Draw.AlignCenter, Draw.AlignMiddle, GameFont.Default, s);
        }
        else
            Text(x + 40 * s, y + 22 * s, _texts.Get("party.frame.notInWorld"), Grey, Draw.AlignLeft, Draw.AlignTop, GameFont.Default, s);

        DrawCompass(x + width - 15 * s, y + 25 * s, y + height - 3 * s, s, inWorld && !quiet ? state : null, OurPlayer.State());
    }

    // The needle and its label: which way they are, and how far (see PartyFrames).
    private static void DrawCompass(double cx, double cy, double labelY, double s, PlayerState? theirs, PlayerState? mine)
    {
        Draw.Circle(cx, cy, 10 * s, Dark);
        Draw.Circle(cx, cy, 10 * s, Grey, outline: true);
        if (theirs == null || mine == null)
            return;
        var (myInside, myArea) = Split(mine.Place);
        var (theirInside, theirArea) = Split(theirs.Place);
        double? direction = null;
        string label;
        if (myInside == theirInside && myArea == theirArea)
        {
            Cell step = theirs.Cell - mine.Cell;
            int moves = mine.Cell.DistanceTo(theirs.Cell);
            if (moves > 0)
                direction = Direction(step.X, step.Y);
            label = moves.ToString();
        }
        else if (myArea is { } from && theirArea is { } to && from != to)
        {
            direction = Direction(to.X - from.X, to.Y - from.Y);
            label = Math.Max(Math.Abs(to.X - from.X), Math.Abs(to.Y - from.Y)) + "a";
        }
        else
        {
            int floor = FloorOf(theirInside);
            label = floor > 0 ? "F" + floor : "in";
        }
        if (direction is { } angle)
        {
            Point At(double length, double degrees)
                => new(cx + length * Math.Cos(degrees * Math.PI / 180), cy - length * Math.Sin(degrees * Math.PI / 180));
            var tip = At(8 * s, angle);
            var left = At(4 * s, angle + 140);
            var right = At(4 * s, angle - 140);
            var tail = At(5 * s, angle + 180);
            Draw.Triangle(tip.X, tip.Y, left.X, left.Y, right.X, right.Y, Gold);
            Draw.Triangle(tail.X, tail.Y, left.X, left.Y, right.X, right.Y, NeedleBack);
        }
        else
            Draw.Circle(cx, cy, 2 * s, Gold);
        Text(cx, labelY, label, Grey, Draw.AlignCenter, Draw.AlignBottom, GameFont.Digits, s);
    }

    // GameMaker's point_direction for a step (dx, dy): degrees, anticlockwise from right, y down.
    private static double Direction(double dx, double dy) => Math.Atan2(-dy, dx) * 180 / Math.PI;

    // A place (WorldMap.Place: "room#f2@12_7") as the room and floor, and the world-map area (none in the prologue).
    private static (string Inside, WorldTile? Area) Split(string place)
    {
        int at = place.LastIndexOf('@');
        if (at < 0)
            return (place, null);
        string[] cell = place[(at + 1)..].Split('_');
        return cell.Length == 2 && int.TryParse(cell[0], out int x) && int.TryParse(cell[1], out int y)
            ? (place[..at], new WorldTile(x, y))
            : (place, null);
    }

    private static int FloorOf(string inside)
    {
        int at = inside.LastIndexOf("#f", StringComparison.Ordinal);
        return at >= 0 && int.TryParse(inside[(at + 2)..], out int floor) ? floor : 0;
    }

    // One bar, drawn as the HUD draws its own (scr_healbar): the empty bar, the filled part up to `part`, and
    // "value/max" in the digit font on top - squeezed to `width`.
    private static void Bar(double x, double y, double width, double part, double s, string back, string fill, string text)
    {
        int backSprite = Asset(back), fillSprite = Asset(fill);
        if (backSprite < 0 || fillSprite < 0)
            return;
        double backWidth = Draw.SpriteWidth(backSprite), fillWidth = Draw.SpriteWidth(fillSprite), height = Draw.SpriteHeight(fillSprite);
        Draw.SpritePart(backSprite, 0, 0, 0, backWidth, height, x, y, width / backWidth, s);
        double filled = Math.Clamp(Math.Round(fillWidth * Math.Clamp(part, 0, 1)), 0, fillWidth);
        if (filled > 0)
            Draw.SpritePart(fillSprite, 0, 0, 0, filled, height, x, y, width / fillWidth, s);
        Text(x + width / 2, y + height * s / 2, text, Draw.White, Draw.AlignCenter, Draw.AlignMiddle, GameFont.Digits, s);
    }

    // The game's own text call (its fonts, alignment and shadow), at its usual half size of the font times the
    // frame's scale. (This runner has no draw_set_transform to set - the call stops the game's whole HUD pass -
    // and the game's script takes the scale in hand.)
    private static void Text(double x, double y, string text, int colour, int halign, int valign, GameFont font, double scale)
        => Scripts.scr_drawText.Call(null, x, y, text, colour, halign, valign,
            Game.Global[font == GameFont.Digits ? "f_digits" : "f_dmg"], 0.5 * scale, 1);

    // Their skills still on cooldown (their packet's counts above 0), in the order sent.
    private List<(string Name, float Kd)> Cooling()
        => Player.Skills is { } sent
            ? sent.Actives.Where(active => active.Kd > 0).Select(active => (active.Name, active.Kd)).ToList()
            : new List<(string, float)>();

    // How many rows the status effects take (the cooldown row starts under them; none while they're not shown):
    // their one row, however many icons it holds.
    private int EffectsRows(PartyInfo? party)
        => _showEffects() && party is { Effects.Length: > 0 } ? 1 : 0;

    // A cooling icon's centre: rows of six to the frame's left, under the effects' row - the very places the
    // effects' own row is drawn at, a row on.
    private static (double Cx, double Cy) CooldownCenter(double x, double y, double s, int index, int effectsRows)
        => (x - 9 * s - index % 6 * 15 * s, y + 12 * s + effectsRows * 15 * s + index / 6 * 15 * s);

    // The skill hover for the icon under the mouse: the game's own, made as the icon's would be on the card
    // (scr_hoverCreate with o_hoverSkill as the content, its placements as o_skill_ico asks them) - its title,
    // type, cooldown, mana, attributes and coloured description all the game's. Its parent is the icon, put at
    // the icon's cell (AnchorIcon), so the hover shows there. Nothing for no icon (no stand-in of theirs here),
    // and off the icons it goes.
    private void UpdateHover(string? name, (double Cx, double Cy) at)
    {
        if (name == _hoverSkill)
        {
            if (name != null)
                AnchorIcon(at);
            return;
        }
        ClearHover();
        if (name == null || _skillIcon(name) is not { } icon || !icon.Exists)
            return;
        int content = Gm.AssetGetIndex("o_hoverSkill");
        if (content < 0)
            return;
        _hoverSkill = name;
        AnchorIcon(at);
        using GmArray placements = GmArray.From(new GmValue[] { 0, 1, -8, 0, 2, 1, 8, 0, 1, 0, 0, -8, 1, 2, 0, 8 });
        try { _hover = Game.CallScript("scr_hoverCreate", default, icon, icon, content, placements).AsInstance; }
        catch (GameCallException) { _hoverSkill = null; }
    }

    // The icon put where its cooling icon is drawn, in the game's GUI places: the mod's UI place plus the full
    // window's GUI origin - read live (global.guiMouseX against Mouse.X, both the same mouse), so no letterbox
    // or window offset is guessed. Only when it moved.
    private void AnchorIcon((double Cx, double Cy) at)
    {
        if (at.Cx == _anchorX && at.Cy == _anchorY)
            return;
        _anchorX = at.Cx;
        _anchorY = at.Cy;
        if (_skillIcon(_hoverSkill ?? "") is not { } icon || !icon.Exists)
            return;
        // (The offset from the visible base's own origin: it sits at -5000 in the GUI's places.)
        double gx = at.Cx + 5000 + Game.Global["guiMouseX"].AsReal - Mouse.X;
        double gy = at.Cy + 5000 + Game.Global["guiMouseY"].AsReal - Mouse.Y;
        try { Game.CallScript("scr_guiLayoutOffsetUpdate", icon, icon, gx, gy); }
        catch (GameCallException) { }
    }

    // The buff hover for the status effect icon under the mouse, the game's own (o_hoverBuff, the one a
    // c_abstract_states makes on hover): its owner a plain c_abstract_states instance of ours, filled from the
    // effect's name - the display name and description from the game's own texts (a buff instance's are put there
    // by scr_buff_atr, from the same maps) - and put at the icon's cell, so the hover shows there. Only names of
    // a player's effects travel, so the numbers a real instance would fill (durations, stacks) are left out, and
    // its unresolved /*...*/ placeholders with them. The owner and the hover go together when the mouse leaves,
    // the effect changes, or the row does.
    private void UpdateBuffHover(string? effect, (double Cx, double Cy) at)
    {
        // (A faded hover's owner, kept till its last frame: gone now.)
        if (!_buffOwner.IsNone && (_buffHover.IsNone || !_buffHover.Exists))
        {
            if (_buffOwner.Exists)
                _buffOwner.Destroy(runDestroyEvent: false);
            _buffOwner = default;
        }
        if (effect == _hoverEffect)
        {
            if (effect != null && !_buffOwner.IsNone && _buffOwner.Exists)
                AnchorAt(at, _buffOwner);
            return;
        }
        ClearBuffHover(fading: true);
        if (effect == null)
            return;
        int obj = Gm.AssetGetIndex("c_abstract_states"), content = Gm.AssetGetIndex("o_hoverBuff");
        if (obj < 0 || content < 0)
            return;
        Instance owner;
        try { owner = Game.CallBuiltin("instance_create_depth", -15000, -15000, -12250, obj).AsInstance; }
        catch (GameCallException) { return; }
        if (owner.IsNone || !owner.Exists)
            return;
        _buffOwner = owner.Persist();
        _hoverEffect = effect;
        // (Its target - the unit a real state sits on: none, as the game spells noone (-4). The game's own
        // walks of c_abstract_states read target bare - o_enemy's Destroy (is_player(target)), o_player's
        // Create (instance_exists(target)) and Destroy, the state's own Destroy and alarm 2 - and an unset
        // variable takes the game down on the read: any enemy destroyed under this hover (the game's death
        // sequence, its Destroy event) crashed on it. Noone reads as no unit to every one of them, and the
        // state's own walks skip it. A real instance's is never set here: o_player's Create would take the
        // hover for the player's buff and list it among them.)
        _buffOwner["target"] = -4;
        // A passive, invisible, unowned instance: it draws nothing, ticks nothing, and is saved nowhere.
        _buffOwner["visible"] = false;
        _buffOwner["persistent"] = false;
        _buffOwner["name"] = BuffText("buff_name_text", effect, effect);
        // (Its description as its own game resolved it - the numbers real there - its turns left, its type, and
        // the data map the hover lists as attributes: only that game has the effect instance. Without any word
        // of it, the raw text, placeholders taken out.)
        var (mid, duration, type, typeCol, data) = EffectData(effect);
        _buffOwner["mid_text"] = mid;
        _buffOwner["duration"] = duration;
        _buffOwner["draw_duration"] = duration > 0;
        _buffOwner["type"] = type == "N/A" ? "" : type;
        if (typeCol != 0)
            _buffOwner["type_col"] = typeCol;
        if (data != null && _buffOwner.Get("data").AsDsMap is { Exists: true } own
            && DsMap.FromJson(data.ToJsonString()) is { } copy)
        {
            try { own.AssignFrom(copy); }
            finally { copy.Destroy(); }
        }
        AnchorAt(at, _buffOwner);
        using GmArray placements = GmArray.From(new GmValue[] { 1, 2, 0, 5 });
        try { _buffHover = Game.CallScript("scr_hoverCreate", default, _buffOwner, _buffOwner, content, placements).AsInstance; }
        catch (GameCallException) { }
    }

    // The owner put where its icon is drawn: a raw instance (not a GUI child) sits at the mod's UI place plus the
    // full window's GUI origin - the same live read as AnchorIcon, without a base's -5000 to pass.
    private static void AnchorAt((double Cx, double Cy) at, Instance owner)
    {
        double gx = at.Cx + Game.Global["guiMouseX"].AsReal - Mouse.X;
        double gy = at.Cy + Game.Global["guiMouseY"].AsReal - Mouse.Y;
        owner["x"] = gx;
        owner["y"] = gy;
    }

    // An effect's hover data as the sending game resolved it (PartyInfo.EffectTexts, JSON by object name): its
    // description, turns left, type, type colour and data map. With no word of it, the raw description text from
    // the game's own map, its /*...*/ placeholders taken out, and nothing else.
    private (string Mid, double Duration, string Type, int TypeCol, JsonNode? Data) EffectData(string effect)
    {
        if (Player.Party is { EffectTexts.Length: > 0 } info)
        {
            try
            {
                if (JsonNode.Parse(info.EffectTexts) is JsonObject all && all[effect] is JsonObject entry)
                    return (entry["m"]?.GetValue<string>() ?? "",
                        entry["d"] is JsonValue d && d.TryGetValue(out double duration) ? duration : 0,
                        entry["t"]?.GetValue<string>() ?? "",
                        entry["c"] is JsonValue c && c.TryGetValue(out double colour) ? (int)colour : 0,
                        entry["x"]);
            }
            catch (Exception) { }
        }
        return (StripPlaceholders(BuffText("buff_desc_text", effect, "None")), 0, "", 0, null);
    }

    // A buff text (name, description) from the game's map, by the effect's object name - the base's word when it has none.
    private static string BuffText(string map, string effect, string fallback)
        => Game.Global[map].AsDsMap is { } texts && texts[effect] is { Kind: GmKind.String } text ? text.AsString : fallback;

    // A text's /*...*/ placeholders taken out (the values they name are a real buff instance's data, which only
    // names travel of - left in, they'd draw raw).
    private static string StripPlaceholders(string text)
        => text.Contains("/*") ? System.Text.RegularExpressions.Regex.Replace(text, @"/\*[^*]*\*/", "") : text;

    // The buff hover (and its owner) taken away: fading, the hover fades as the game's own do (scr_hoverDestroy)
    // and its owner is kept till it's gone (the next update destroys it) - else both go at once.
    private void ClearBuffHover(bool fading)
    {
        if (!_buffHover.IsNone && _buffHover.Exists)
        {
            if (fading)
            {
                Game.CallScript("scr_hoverDestroy", default, _buffHover);
                _buffHover = default;
                _hoverEffect = null;
                return;
            }
            Game.CallScript("scr_hoverDestroy", default, _buffHover, false);
        }
        _buffHover = default;
        if (!_buffOwner.IsNone && _buffOwner.Exists)
            _buffOwner.Destroy(runDestroyEvent: false);
        _buffOwner = default;
        _hoverEffect = null;
    }

    // The skill hover taken away, its fade-out as the game's own hovers go (scr_hoverDestroy).
    internal void ClearHover()
    {
        if (!_hover.IsNone && _hover.Exists)
            Game.CallScript("scr_hoverDestroy", default, _hover);
        _hover = default;
        _hoverSkill = null;
        _anchorX = _anchorY = double.NaN;
        ClearBuffHover(fading: false);
    }

    // A skill's icon sprite (its inspection icon object's sprite), looked up once.
    private static int SkillSprite(string name)
    {
        string key = "skill:" + name;
        if (!Assets.TryGetValue(key, out int sprite))
        {
            int obj = Gm.AssetGetIndex("o_skill_" + name.ToLowerInvariant() + "_ico");
            Assets[key] = sprite = obj >= 0 ? Game.CallBuiltin("object_get_sprite", obj).AsInt : -1;
        }
        return sprite;
    }

    private static int EffectIcon(string effect)
    {
        string key = "icon:" + effect;
        if (!Assets.TryGetValue(key, out int icon))
            Assets[key] = icon = UnitEffects.IconOf(effect);
        return icon;
    }

    private static int Asset(string name)
    {
        if (!Assets.TryGetValue(name, out int index))
            Assets[name] = index = Gm.AssetGetIndex(name);
        return index;
    }
}
