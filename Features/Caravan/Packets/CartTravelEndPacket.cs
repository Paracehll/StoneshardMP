using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Caravan;

/// <summary>To everyone: the sender's Verren's cart ride has begun in earnest - to the settlement it named at the
/// start. Those riding along in the dark come out there: the game's own travel to it, as their own (CartTravel).</summary>
public readonly record struct CartTravelEndPacket(string Settlement) : IPacket
{
    public const byte PacketId = 108;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer) => writer.Write(Settlement);

    public static CartTravelEndPacket Read(ref SpanReadWrite reader) => new(reader.ReadString());
}
