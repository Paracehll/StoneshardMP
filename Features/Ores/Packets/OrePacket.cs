using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Ores;

// An ore vein in a place players share (OreSync), for that place (PlayerState.Place): mined (Kind Damage: Key
// its position key, Amount the HP lost), or the place owner's roster (Kind Roster: Data its veins as JSON
// OreState[]).
public readonly record struct OrePacket(string Place, OreKind Kind, string Key, double Amount, string Data) : IPacket
{
    public const byte PacketId = 106;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write((byte)Kind);
        writer.Write(Key);
        writer.Write(Amount);
        writer.Write(Data);
    }

    public static OrePacket Read(ref SpanReadWrite reader) => new(
        Place: reader.ReadString(),
        Kind: (OreKind)reader.ReadByte(),
        Key: reader.ReadString(),
        Amount: reader.ReadDouble(),
        Data: reader.ReadString());
}
