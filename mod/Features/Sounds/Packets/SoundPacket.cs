using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Sounds;

/// <summary>To everyone: the sender's game played a sound - the sound's asset index, and how: once (a shout, a shot
/// let go), looped (a bow drawn), or stopped (that loop's end). Heard from their character in the others' games.</summary>
public readonly record struct SoundPacket(int Sound, byte Mode) : IPacket
{
    public const byte PacketId = 79;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Sound);
        writer.Write(Mode);
    }

    public static SoundPacket Read(ref SpanReadWrite reader)
        => new(Sound: reader.Read<int>(), Mode: reader.Read<byte>());
}
