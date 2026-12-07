using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Dev;

/// <summary>Dev tools, to everyone: take every status effect off every player in the game that receives this - its
/// own player's, and the stand-in mirrors it holds - so one button's press is the session's word, not one screen's.</summary>
public readonly record struct StatusesClearPacket() : IPacket
{
    public const byte PacketId = 84;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer) { }

    public static StatusesClearPacket Read(ref SpanReadWrite reader) => new();
}
