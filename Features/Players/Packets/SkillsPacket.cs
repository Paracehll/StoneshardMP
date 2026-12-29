using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Players;

// Our skills as the inspection card shows them (PlayerSkills, as text): sent when they change, and now and then anyway.
public readonly record struct SkillsPacket(string Values) : IPacket
{
    public const byte PacketId = 103;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer) => writer.Write(Values);

    public static SkillsPacket Read(ref SpanReadWrite reader) => new(
        Values: reader.ReadString());
}
