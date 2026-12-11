using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Areas;

/// <summary>A follower to the place's owner: the wilds' ambush trigger fired under our player (o_ambush_trigger's
/// cell), for the owner to let the brigand group out around their stand-in - the ambush is one of the owner's
/// fights (AreaUnits), not a group of our own the roster would take away.</summary>
public readonly record struct AmbushTriggeredPacket(string Place, double X, double Y) : IPacket
{
    public const byte PacketId = 97;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(X);
        writer.Write(Y);
    }

    public static AmbushTriggeredPacket Read(ref SpanReadWrite reader)
        => new(reader.ReadString(), reader.ReadDouble(), reader.ReadDouble());
}
