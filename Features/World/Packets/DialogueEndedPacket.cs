using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.World;

/// <summary>A dialogue that ran to its end in the game that said it - any dialogue, its root named - told so
/// every game can put its own copy of a cutscene dialogue's world right: the cutscene it may still be showing
/// stopped, its own window of that dialogue closed, and where the story ends in battle, the battle entered
/// (DialogueEndSync).</summary>
public readonly record struct DialogueEndedPacket(string Root) : IPacket
{
    public const byte PacketId = 115;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Root);
    }

    public static DialogueEndedPacket Read(ref SpanReadWrite reader) => new(reader.ReadString());
}
