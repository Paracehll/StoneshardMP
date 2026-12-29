using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Chests;

// A container in the world in a place players share (ChestSync), by its key (ChestSync.KeyOf), for that place
// (PlayerState.Place): the sender has opened it, or closed it with these contents, or the place's owner says what's in
// it. The data is the contents as compressed JSON (JoinCompression: Containers.ContentsJson); none for Opened. The
// stamp is how new the sender says the contents are (ChestSync.NewStamp): a game takes them only if they're newer than
// what it holds of that container (ChestSync.Newer) - 0 for Opened, and for the owner's word of one it has never held
// news of, taken only where nothing is held at all.
public readonly record struct ChestPacket(string Place, string Key, ChestKind Kind, long Stamp, byte[] Data) : IPacket
{
    public const byte PacketId = 37;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(Key);
        writer.Write((byte)Kind);
        writer.Write(Stamp);
        writer.Write(Data.Length);
        writer.Write((System.ReadOnlySpan<byte>)Data);
    }

    public static ChestPacket Read(ref SpanReadWrite reader) => new(
        Place: reader.ReadString(),
        Key: reader.ReadString(),
        Kind: (ChestKind)reader.ReadByte(),
        Stamp: reader.ReadInt64(),
        Data: JoinCompression.ReadBlob(ref reader));
}
