using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Caravan;

/// <summary>Client to host: a player has built their race's shrine at the caravan - ShrineSync.Keys' bit, 0 the
/// human's, 1 the elf's, 2 the dwarf's. The host counts it built in the caravan's state and sends its word
/// (ShrineStatePacket) on, so every game draws the same shrines.</summary>
public readonly record struct ShrineBuildPacket(byte Bit) : IPacket
{
    public const byte PacketId = 110;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer) => writer.Write(Bit);

    public static ShrineBuildPacket Read(ref SpanReadWrite reader) => new(reader.ReadByte());
}
