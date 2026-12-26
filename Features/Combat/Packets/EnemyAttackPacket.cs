using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

// Owner to client: one of the owner's units (its sync id, AreaUnits) attacks the client's
// character - resolved in the client's game. The skill lines the owner's game made for the
// attack come separately on a FrameLogPacket, not here.
public readonly record struct EnemyAttackPacket(long UnitId) : IPacket
{
    public const byte PacketId = 28;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(UnitId);
    }

    public static EnemyAttackPacket Read(ref SpanReadWrite reader) => new(
        UnitId: reader.Read<long>());
}
