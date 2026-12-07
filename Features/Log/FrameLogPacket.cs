using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Log;

// One game frame's action-log lines, from one game's slot, to the others in the same place.
// The frame it belongs to, so every game can tell which lines are still "this frame" (and
// suppress them when it replays/applying remote actions), plus the lines themselves, joined
// with '\n' as the combat packets did. One sender per line: capture only when not replaying
// or showing what another game sent.
public readonly record struct FrameLogPacket(string Place, int Frame, byte Slot, string Logs) : IPacket
{
    public const byte PacketId = 77;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(Frame);
        writer.Write(Slot);
        writer.Write(Logs);
    }

    public static FrameLogPacket Read(ref SpanReadWrite reader) => new(
        Place: reader.ReadString(),
        Frame: reader.ReadInt32(),
        Slot: reader.ReadByte(),
        Logs: reader.ReadString());
}
