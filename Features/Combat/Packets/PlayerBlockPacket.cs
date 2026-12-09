using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

/// <summary>Player to player: an attack on another player's stand-in was blocked in our game, which spent the stand-in's
/// Block_Power - sent so their real character's block power is spent too (FriendlyFire, PR #99's way).</summary>
public readonly record struct PlayerBlockPacket(float BlockPower) : IPacket
{
    public const byte PacketId = 91;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer) => writer.Write(BlockPower);

    public static PlayerBlockPacket Read(ref SpanReadWrite reader) => new(BlockPower: reader.Read<float>());
}
