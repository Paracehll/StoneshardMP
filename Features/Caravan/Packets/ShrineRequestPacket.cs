using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Caravan;

/// <summary>Client to host: which of the caravan's prayer altars are built - the shrines for the human, the elf and the
/// dwarf. The host answers with ShrineStatePacket.</summary>
public readonly record struct ShrineRequestPacket : IPacket
{
    public const byte PacketId = 104;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer) { }

    public static ShrineRequestPacket Read(ref SpanReadWrite reader) => new();
}
