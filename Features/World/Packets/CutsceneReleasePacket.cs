using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.World;

/// <summary>A cutscene our own game's story ran to its end has ended - the talker's, the player whose dialogue
/// was advancing it - told so every game releases the cutscene it shows of it: a client replaying the talker's
/// shared story steps can be left with no stopper of its own, its controller's cutscene_on holding every input
/// for the room's whole stay (CutsceneReleaseSync).</summary>
public readonly record struct CutsceneReleasePacket : IPacket
{
    public const byte PacketId = 114;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
    }

    public static CutsceneReleasePacket Read(ref SpanReadWrite reader) => default;
}