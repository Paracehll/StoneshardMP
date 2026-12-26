using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Dev;

/// <summary>Dev tools, to everyone: take every enemy off this floor in the game that receives this - each
/// game takes its own's out, so one button's press is the session's word, not one screen's. Players'
/// stand-ins and summons are left.</summary>
public readonly record struct EnemiesClearPacket() : IPacket
{
    public const byte PacketId = 112;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer) { }

    public static EnemiesClearPacket Read(ref SpanReadWrite reader) => new();
}
