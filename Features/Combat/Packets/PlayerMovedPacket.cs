using StoneForge;
using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

// Caster to their target: a movement spell of ours (Planar Exchange, a Wormhole's teleport) has moved your stand-in.
// The cell it went to - wherever the spell ran, in whatever game that is (the owner's mark ticks on their machine,
// not the follower's). Your game puts your real character there the same way (a teleport, as the swap is), and your
// own state sync carries the move to everyone else. Sent whatever the teamkill setting is: these spells trade
// places, they don't harm.
public readonly record struct PlayerMovedPacket(short CellX, short CellY) : IPacket
{
    public const byte PacketId = 90;

    public byte Id => PacketId;

    /// <summary>The cell their stand-in was moved to.</summary>
    public Cell Cell => new(CellX, CellY);

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(CellX);
        writer.Write(CellY);
    }

    public static PlayerMovedPacket Read(ref SpanReadWrite reader) => new(
        CellX: reader.ReadInt16(),
        CellY: reader.ReadInt16());
}
