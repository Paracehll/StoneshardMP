using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Caravan;

/// <summary>To everyone: the host's caravan travel on the world map, in phases - 0: arranging (its confirm window
/// is open, at a place and cell: the reach shows around them there, who'd ride along), 1: riding (the cart under
/// way: those within the reach go into the dark), 2: over (nothing shows; the move itself comes as
/// CaravanMovedPacket). Sent by the host alone.</summary>
public readonly record struct CaravanRidePacket(string Place, short CellX, short CellY, byte Phase) : IPacket
{
    public const byte PacketId = 109;
    public const byte Arranging = 0, Riding = 1, Over = 2;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(CellX);
        writer.Write(CellY);
        writer.Write(Phase);
    }

    public static CaravanRidePacket Read(ref SpanReadWrite reader) => new(
        Place: reader.ReadString(),
        CellX: reader.ReadInt16(),
        CellY: reader.ReadInt16(),
        Phase: reader.ReadByte());
}
