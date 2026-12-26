using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

/// <summary>A stand-in blocked in another game (an arrow, a sling stone, a throw, a swing, a magic shell), which spent
/// the stand-in's Block_RecoveryStatus there - send how much it spent (a fraction of Block_PowerMax, as the game took
/// it off) so their real character's block power is spent the same. A spent amount, not the stand-in's new Block_Power:
/// the stand-in's recovery is its own in this game (only its Block_Power is synced from their profile, and re-put every
/// step), so the new value here needn't be the one their character would have - the amount spent is the same either
/// way.</summary>
public readonly record struct PlayerBlockPacket(float BlockSpent) : IPacket
{
    public const byte PacketId = 79;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer) => writer.Write(BlockSpent);

    public static PlayerBlockPacket Read(ref SpanReadWrite reader) => new(BlockSpent: reader.Read<float>());
}
