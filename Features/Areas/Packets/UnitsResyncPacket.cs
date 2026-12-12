using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Areas;

/// <summary>A follower's ask for the area's full roster again (AreaUnits): sent when it has nothing the changes
/// would go on - it started following, its bindings were forgotten, the place changed. The owner answers with an
/// <see cref="AreaUnitsPacket"/>; after that only the changes travel (AreaUnitsDeltaPacket).</summary>
public readonly record struct UnitsResyncPacket(string Place) : IPacket
{
    public const byte PacketId = 98;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer) => writer.Write(Place);

    public static UnitsResyncPacket Read(ref SpanReadWrite reader) => new(Place: reader.ReadString());
}
