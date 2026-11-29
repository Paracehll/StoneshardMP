using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

/// <summary>Owner to client: one of the owner's units hit the client's character or summon stand-in with something other
/// than an attack (a projectile, a spell, a thrown item); the damage is final and taken in the client's game. Logs holds
/// the owner's own action-log lines for the cast and the hit, which only its game made.</summary>
public readonly record struct PlayerHitPacket(long UnitId, float Damage, long SummonId, string Logs) : IPacket
{
    public const byte PacketId = 76;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(UnitId);
        writer.Write(Damage);
        writer.Write(SummonId);
        writer.Write(Logs);
    }

    public static PlayerHitPacket Read(ref SpanReadWrite reader) => new(
        UnitId: reader.Read<long>(),
        Damage: reader.Read<float>(),
        SummonId: reader.Read<long>(),
        Logs: reader.ReadString());
}
