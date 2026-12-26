using System;
using StoneForge;

namespace StoneshardMP.Features.Party;

// The day's clock, over the party frames it hangs with (PartyFrames): the game's own 24 hours as the turn
// multiplier has them, in the digit font on a frame of the party's look. Its tooltip - the day's progress in
// turns and the multiplier - is told it as the clock is told the time (PartyFrames.Tick).
internal sealed class ClockLabel : UIElement
{
    private readonly Func<double> _scale;

    public ClockLabel(Func<double> scale) => _scale = scale;

    // The time as "HH:MM", 24 hours (PartyFrames.Tick).
    public string Label { get; set; } = "";

    protected override void OnDraw(double x, double y)
    {
        double s = _scale();
        Draw.Frame(x, y, Width, Height);
        DrawText(x + Width / 2, y + Height / 2 + s, PartyFrame.Gold, Draw.AlignCenter, Draw.AlignMiddle, s);
    }

    // The game's own text call (as PartyFrame.Text): the digit font, its half size times the frame's scale.
    private void DrawText(double x, double y, int colour, int halign, int valign, double s)
        => Scripts.scr_drawText.Call(null, x, y, Label, colour, halign, valign,
            Game.Global["f_digits"], 0.5 * s, 1);
}
