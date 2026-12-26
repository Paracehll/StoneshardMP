using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Sounds;

/// <summary>To everyone: the sender's game played a sound - the sound's asset index, and how: once (a shout, a shot
/// let go), looped (a bow drawn), or stopped (that loop's end). Heard from where the sender's game played it (x, y:
/// the maker's place, a character's or an attack's), as the game's scr_audio_play_at hears it.</summary>
public readonly record struct SoundPacket(int Sound, byte Mode, float X, float Y) : IPacket
{
    public const byte PacketId = 79;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Sound);
        writer.Write(Mode);
        writer.Write(X);
        writer.Write(Y);
    }

    public static SoundPacket Read(ref SpanReadWrite reader)
        => new(Sound: reader.Read<int>(), Mode: reader.Read<byte>(), X: reader.Read<float>(), Y: reader.Read<float>());
}
