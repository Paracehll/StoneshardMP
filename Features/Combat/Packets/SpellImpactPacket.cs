using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

// Visual only. The recipient owns the character (SummonId = -1) or the named summon.
public readonly record struct SpellImpactPacket(string Place, long SummonId, bool FromUnit, float Direction) : IPacket
{
    public const byte PacketId = 118;
    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(SummonId);
        writer.Write(FromUnit);
        writer.Write(Direction);
    }

    public static SpellImpactPacket Read(ref SpanReadWrite reader) => new(
        Place: reader.ReadString(),
        SummonId: reader.Read<long>(),
        FromUnit: reader.ReadBoolean(),
        Direction: reader.ReadSingle());
}
