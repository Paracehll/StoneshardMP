using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Areas;

/// <summary>A story battle's cutscene trigger fired under a player (o_cutscene_start_trigger's cell), and that
/// player was force-moved by it - the first one to walk in. From a follower to the place's owner, who marks it
/// and tells everyone there: every later player walks in under their own power instead of being walked and
/// teleported there in turn (CutsceneTriggerSync).</summary>
public readonly record struct CutsceneTriggerPacket(string Place, double X, double Y) : IPacket
{
    public const byte PacketId = 102;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(X);
        writer.Write(Y);
    }

    public static CutsceneTriggerPacket Read(ref SpanReadWrite reader)
        => new(reader.ReadString(), reader.ReadDouble(), reader.ReadDouble());
}
