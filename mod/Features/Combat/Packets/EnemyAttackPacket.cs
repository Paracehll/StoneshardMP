using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

/// <summary>Owner to client: one of the owner's units (its sync id, AreaUnits) attacks the client's character - resolved
/// in the client's game. Logs holds the owner's own action-log lines for the skill it used, so the client can show them
/// instead of the plain attack line its replay of the attack would make.</summary>
public readonly record struct EnemyAttackPacket(long UnitId, string Logs) : IPacket
{
    public const byte PacketId = 28;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(UnitId);
        writer.Write(Logs);
    }

    public static EnemyAttackPacket Read(ref SpanReadWrite reader) => new(
        UnitId: reader.Read<long>(),
        Logs: reader.ReadString());
}
