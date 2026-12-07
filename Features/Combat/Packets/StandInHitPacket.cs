using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

// Owner to client: one of the owner's units hit the client's character or summon stand-in
// with something other than an attack (a projectile, a spell, a thrown item); the damage is
// final and taken in the client's game. The skill lines the owner's game made come
// separately on a FrameLogPacket, not here.
public readonly record struct StandInHitPacket(long UnitId, float Damage, long SummonId) : IPacket
{
    public const byte PacketId = 92;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(UnitId);
        writer.Write(Damage);
        writer.Write(SummonId);
    }

    public static StandInHitPacket Read(ref SpanReadWrite reader) => new(
        UnitId: reader.Read<long>(),
        Damage: reader.Read<float>(),
        SummonId: reader.Read<long>());
}
