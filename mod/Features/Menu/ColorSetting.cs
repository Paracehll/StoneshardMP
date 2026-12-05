using System;
using StoneForge;

namespace StoneshardMP.Features.Menu;

// A colour setting: the number a slider picks - 0xRRGGBB, shown in hex - with the colour itself drawn beside the
// number as a small rectangle, a line of text tall, moving as the slider does (MpTab builds the row and places
// the preview; this is the value and the drawing of it). StoneForge's setting classes are sealed and register
// with the mod in their constructors, so this wraps the NumberSetting registered for it (saved as its value)
// rather than extending one: the page reads the wrapper, the mod's drawing reads its Value.
public sealed class ColorSetting
{
    // The preview rectangle's edge - the game panels' dark border line.
    private static readonly int Edge = Draw.Rgb(12, 11, 18);

    // The NumberSetting registered for this colour (saved under its key; labels and tooltip by it).
    public NumberSetting Setting { get; }

    // The last value that had colour in it. Black and the greys carry no hue or depth of their own - HSV loses them
    // at 0% brightness - so the brightness slider, back up from 0%, takes the colour from here rather than grow a
    // grey. Set from the value as it loads, and kept up as chromatic values go through.
    private int _chromatic;

    public ColorSetting(NumberSetting setting)
    {
        Setting = setting;
        _chromatic = setting.Value;
    }

    // The colour, 0xRRGGBB (the setting's own value).
    public int Value
    {
        get => Setting.Value;
        set
        {
            Setting.Value = value;
            if (Hsv(value).Saturation > 0)
                _chromatic = value;
        }
    }

    // Whether it's on the settings page (the setting's own).
    public bool Visible => Setting.Visible;

    // The colour's hue (0-360): what the first slider picks. The rest of the colour - how deep, how bright - is
    // its to leave alone.
    public double Hue => Hsv(Value).Hue;

    // The colour's brightness (0-1): what the second slider picks. The hue and the depth are its to leave alone.
    public double Brightness => Hsv(Value).Brightness;

    // The colour with its hue set: same depth and brightness, another place around the wheel. A colourless one
    // (a grey has no hue of its own) takes the hue at full depth, so the slider has something to do.
    public static int WithHue(int rgb, double hue)
    {
        (double _, double saturation, double brightness) = Hsv(rgb);
        return Rgb(hue, saturation == 0 ? 1 : saturation, brightness);
    }

    // The colour at another brightness: same hue and depth - 0 is black, 1 the brightest the colour is. Coming back
    // up from 0% the value is black, which has no hue or depth of its own to grow: the last chromatic colour stands
    // in for it, and the colour is what it was rather than a grey.
    public int AtBrightness(double brightness)
    {
        int rgb = Value;
        if (Hsv(rgb).Saturation == 0 && brightness > 0)
            rgb = _chromatic;
        (double hue, double saturation, _) = Hsv(rgb);
        return Rgb(hue, saturation, Math.Clamp(brightness, 0, 1));
    }

    // Hue (0-360), saturation and brightness (0-1) of a colour.
    private static (double Hue, double Saturation, double Brightness) Hsv(int rgb)
    {
        double r = ((rgb >> 16) & 0xFF) / 255.0, g = ((rgb >> 8) & 0xFF) / 255.0, b = (rgb & 0xFF) / 255.0;
        double max = Math.Max(r, Math.Max(g, b)), min = Math.Min(r, Math.Min(g, b)), span = max - min;
        double hue = span == 0 ? 0
            : max == r ? (g - b) / span % 6
            : max == g ? (b - r) / span + 2
            : (r - g) / span + 4;
        hue *= 60;
        if (hue < 0)
            hue += 360;
        return (hue, max == 0 ? 0 : span / max, max);
    }

    // The colour those make: the hue around the wheel, the saturation its depth, the brightness its light.
    private static int Rgb(double hue, double saturation, double brightness)
    {
        double c = brightness * saturation;
        double h = (hue % 360 + 360) % 360 / 60.0;
        double x = c * (1 - Math.Abs(h % 2 - 1));
        (double r, double g, double b) = h < 1 ? (c, x, 0.0) : h < 2 ? (x, c, 0.0) : h < 3 ? (0.0, c, x)
            : h < 4 ? (0.0, x, c) : h < 5 ? (x, 0.0, c) : (c, 0.0, x);
        double m = brightness - c;
        return ((int)Math.Round((r + m) * 255) << 16) | ((int)Math.Round((g + m) * 255) << 8)
            | (int)Math.Round((b + m) * 255);
    }

    // The colour as the game's drawing reads it: draw_set_colour and friends take red in the low byte ($BBGGRR -
    // what make_color_rgb builds), so the 0xC20202 typed as red goes to them as $0202C2. Everything that hands
    // the value to a game draw call goes through here - the preview too, so it shows what will be drawn.
    public static int GameColour(int rgb) => Draw.Rgb(rgb & 0xFF, (rgb >> 8) & 0xFF, (rgb >> 16) & 0xFF);

    // The live preview: reads the value as it draws, so it moves with the slider. MpTab gives it its place and
    // size; it takes no clicks (the slider under the mouse keeps them).
    public UIElement Preview() => new Swatch(this);

    private sealed class Swatch : UIElement
    {
        private readonly ColorSetting _colour;

        public Swatch(ColorSetting colour)
        {
            _colour = colour;
            HitTest = false;
        }

        protected override void OnDraw(double x, double y)
        {
            Draw.Rectangle(x, y, x + Width - 1, y + Height - 1, GameColour(_colour.Value));
            Draw.Rectangle(x, y, x + Width - 1, y + Height - 1, Edge, outline: true);
        }
    }
}
