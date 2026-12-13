using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

/// <summary>Client to host: an effect on one of the host's units (its sync id, AreaUnits) was ended in the client's
/// game by the hit the game ends it with - the ancient troll's regeneration, taken off by a melee strike - and the
/// host's real one must come off too, its own Destroy event (the locks it held, its end animation) run there. The
/// effect is named by its object ("o_b_troll_regeneration").</summary>
public readonly record struct UnitEffectRemovedPacket(long UnitId, string Effect) : IPacket
{
    public const byte PacketId = 101;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(UnitId);
        writer.Write(Effect);
    }

    public static UnitEffectRemovedPacket Read(ref SpanReadWrite reader) => new(
        UnitId: reader.Read<long>(),
        Effect: reader.ReadString());
}
