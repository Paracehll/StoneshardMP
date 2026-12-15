using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Caravan;

/// <summary>To everyone: the sender is riding Verren's cart from a place (its key: WorldMap.Place), standing at a
/// cell, to a settlement (the game's location name: "BrynnSuburbs"). The players in that place within the ride's
/// reach of that cell ride along in the dark till the ride's end (CartTravelEndPacket).</summary>
public readonly record struct CartTravelPacket(string From, string Settlement, short RiderCellX, short RiderCellY) : IPacket
{
    public const byte PacketId = 71;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(From);
        writer.Write(Settlement);
        writer.Write(RiderCellX);
        writer.Write(RiderCellY);
    }

    public static CartTravelPacket Read(ref SpanReadWrite reader) => new(
        From: reader.ReadString(),
        Settlement: reader.ReadString(),
        RiderCellX: reader.ReadInt16(),
        RiderCellY: reader.ReadInt16());
}
