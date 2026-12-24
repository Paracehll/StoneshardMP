using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Caravan;

/// <summary>To everyone but the drinker: the gamekeeper's brew was drunk here, so every game that receives it
/// gives its own player the brew's buff too - the game's own making of it (GamekeepersBrew).</summary>
public readonly record struct GamekeepersBrewPacket() : IPacket
{
    public const byte PacketId = 116;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer) { }

    public static GamekeepersBrewPacket Read(ref SpanReadWrite reader) => new();
}
