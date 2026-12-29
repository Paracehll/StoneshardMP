using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Torches;

/// <summary>A wall torch in the sender's place (its key: TorchSync.KeyOf) - unlit, lit, or taken - changed there, or
/// as it is when players come together.</summary>
public readonly record struct TorchPacket(string Place, string Key, byte State) : IPacket
{
    public const byte PacketId = 117;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(Key);
        writer.Write(State);
    }

    public static TorchPacket Read(ref SpanReadWrite reader) => new(
        Place: reader.ReadString(),
        Key: reader.ReadString(),
        State: reader.ReadByte());
}