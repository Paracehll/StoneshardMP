using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Clock;

/// <summary>Whoever sleeps - the host or a client - to everyone else: the sleep began (Asleep: fade out - "<name> is
/// sleeping...") or is over (not: fade back in), with the sleeper's clock as it is (GameClock.Snapshot:
/// "seconds|minutes|hours|days|months") - its hours, everyone's. Waking, where it slept (its place) and the vigor its
/// sleep gave it (o_b_fresh: the turns, and the most it can stack to; 0: none - a poor bed, nightmares). Also sent, not
/// Asleep and without a fade before it, when its time jumped another way (a fast travel). Rest: how the sleep rested the
/// sleeper - the arguments of the game's scr_lifeParamsUpdate (the hours, then how much each need, wound and fatigue is
/// restored), comma-separated; "" if it didn't sleep: everyone rests the same, wherever they stand.</summary>
public readonly record struct SleepPacket(bool Asleep, string Clock, string Place, double Vigor, double VigorMax, string Rest = "") : IPacket
{
    public const byte PacketId = 55;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Asleep);
        writer.Write(Clock);
        writer.Write(Place);
        writer.Write(Vigor);
        writer.Write(VigorMax);
        writer.Write(Rest);
    }

    public static SleepPacket Read(ref SpanReadWrite reader)
        => new(reader.ReadBoolean(), reader.ReadString(), reader.ReadString(), reader.ReadDouble(), reader.ReadDouble(),
            reader.ReadString());
}
