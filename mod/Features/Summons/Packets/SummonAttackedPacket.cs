using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Summons;

/// <summary>Owner to a summon's caster: one of the owner's units (its sync id, AreaUnits) attacked the stand-in of the
/// caster's summon (its id in the caster's game) - resolved in the caster's game, its copy of the unit attacking the real
/// summon, as an attack on a player's stand-in is (EnemyAttackPacket). Logs holds the owner's own action-log lines for
/// the skill it used.</summary>
public readonly record struct SummonAttackedPacket(long UnitId, long SummonId, string Logs) : IPacket
{
    public const byte PacketId = 58;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(UnitId);
        writer.Write(SummonId);
        writer.Write(Logs);
    }

    public static SummonAttackedPacket Read(ref SpanReadWrite reader) => new(
        reader.Read<long>(),
        reader.Read<long>(),
        reader.ReadString());
}
