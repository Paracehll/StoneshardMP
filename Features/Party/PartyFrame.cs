using System;
using System.Collections.Generic;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Party;

// One player's frame (see PartyFrames).
internal sealed class PartyFrame : UIElement
{
    // (Their state older than this: they've gone quiet.)
    private const long QuietMs = 5000;
    internal static readonly int Gold = Draw.Rgb(214, 186, 120), Grey = Draw.Rgb(140, 132, 120), Dark = Draw.Rgb(17, 16, 26),
        CombatRed = Draw.Rgb(230, 110, 80), Coma = Draw.Rgb(200, 90, 200), NeedleBack = Draw.Rgb(120, 90, 50),
        LowRed = Draw.Rgb(210, 50, 40), Dimmed = Draw.Rgb(64, 64, 64);
    // Assets by name (heads, bars, effect icons), looked up once: -1 for none.
    private static readonly Dictionary<string, int> Assets = new();

    public PartyFrame(RemotePlayer player, ModLocalization texts, Func<double> scale)
    {
        Player = player;
        _texts = texts;
        _scale = scale;
        Width = PartyFrames.FrameWidth;
        Height = PartyFrames.FrameHeight;
    }

    public RemotePlayer Player { get; }
    private readonly ModLocalization _texts;
    private readonly Func<double> _scale;

    protected override void OnUpdate(double deltaTime)
    {
        // Hovered: their level, whether they're fighting, and their ping (the host's to them, or ours to the host).
        var lines = new List<string> { Player.Name };
        if (Player.Party is { Level: > 0 } party)
            lines.Add(_texts.Get(party.InCombat ? "party.frame.levelCombat" : "party.frame.level", party.Level));
        if (Player.Ping >= 0)
            lines.Add(_texts.Get("party.frame.ping", Player.Ping));
        Tooltip = string.Join("\n", lines);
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

        // Their status effects: the game's icons, half size, in rows of 6 to the left of the frame.
        if (inWorld && party != null)
            for (int i = 0; i < party.Effects.Length; i++)
                if (EffectIcon(party.Effects[i]) is >= 0 and int icon)
                    Draw.SpriteExt(icon, 0, x - 9 * s - i % 6 * 15 * s, y + 12 * s + i / 6 * 15 * s, 0.5 * s, 0.5 * s);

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
