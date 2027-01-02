using System;
using System.Collections.Generic;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Players;

// The same choice as o_player's Draw Begin. A spell release (scr_unitInterractImpact)
// uses the negative row; the positive row is the reaction of someone hit.
internal sealed class PlayerAnimation
{
    public static byte Row(double diss, bool blinking) => diss switch
    {
        < -5 => 2,
        > 5 => 3,
        _ => blinking ? (byte)1 : (byte)0,
    };

    // Keep the ordinary two-frame cadence, but never skip the start, reversal or
    // release of an action, even if it falls between two movement samples.
    public static bool ShouldSend(PlayerState? last, PlayerState state, int frame) =>
        last == null || frame % 2 == 0 || last.Place != state.Place || last.Row != state.Row
        || (last.ScaleX < 0) != (state.ScaleX < 0) || Math.Abs(state.Diss) > 5 && Math.Abs(state.Diss) > Math.Abs(last.Diss);

    private const long DrawBehindMs = 100;
    private const float JumpDistance = 104;
    private readonly List<(long At, float X, float Y)> _samples = new();
    private PlayerState? _last;

    // The shadow follows draw_x/draw_y even when invisible. Smooth that walk, then
    // add the current sprite's lean relative to it. Interpolating stX/stY directly
    // replayed the lunge 100 ms after its frame, scale and spell had already changed.
    public (float X, float Y) Position(PlayerState state, long receivedAt, long now)
    {
        if (!ReferenceEquals(state, _last))
        {
            long at = receivedAt > 0 ? receivedAt : now;
            if (_last == null || _last.Place != state.Place || at - _samples[^1].At > 1000
                || Math.Abs(_last.ShadowX - state.ShadowX) + Math.Abs(_last.ShadowY - state.ShadowY) > JumpDistance)
                _samples.Clear();
            _last = state;
            _samples.Add((at, state.ShadowX, state.ShadowY));
        }
        long t = now - DrawBehindMs;
        while (_samples.Count > 1 && _samples[1].At <= t)
            _samples.RemoveAt(0);
        var (start, x, y) = _samples[0];
        if (_samples.Count > 1 && t > start)
        {
            var next = _samples[1];
            float f = (float)(t - start) / (next.At - start);
            x += (next.X - x) * f;
            y += (next.Y - y) * f;
        }
        return (x + (state.X - state.ShadowX), y + (state.Y - state.ShadowY));
    }
}
