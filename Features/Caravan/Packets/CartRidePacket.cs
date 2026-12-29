using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Caravan;

/// <summary>To everyone: the sender took a coachman's ride on the world map, from their place (its key:
/// WorldMap.Place). The players near them - within eight tiles of their cell - ride along in the dark till the
/// ride's end (CartRideEndPacket).</summary>
public readonly record struct CartRidePacket(string Place, short RiderCellX, short RiderCellY) : IPacket
{
    public const byte PacketId = 88;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(RiderCellX);
        writer.Write(RiderCellY);
    }

    public static CartRidePacket Read(ref SpanReadWrite reader) => new(
        Place: reader.ReadString(),
        RiderCellX: reader.ReadInt16(),
        RiderCellY: reader.ReadInt16());
}
