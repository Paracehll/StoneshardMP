using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Caravan;

/// <summary>Host to client: the caravan's prayer altars built, a bit for each - bit 0 the human's shrine, 1 the elf's,
/// 2 the dwarf's (ShrineSync.Keys). The host's word on what the caravan has.</summary>
public readonly record struct ShrineStatePacket(byte Mask) : IPacket
{
    public const byte PacketId = 105;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer) => writer.Write(Mask);

    public static ShrineStatePacket Read(ref SpanReadWrite reader) => new(reader.ReadByte());
}
