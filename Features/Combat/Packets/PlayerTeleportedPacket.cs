using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

// Caster to their target: a movement spell of ours (Wormhole, Planar Exchange) has put you somewhere else. The
// place it happened in, and the cell you now stand on in our game - where the spell moved your stand-in. Your
// game puts your real character there the same way (scr_change_coordinat), and your own state sync carries the
// move to everyone else. Sent whatever the teamkill setting is: these spells trade places, they don't harm.
public readonly record struct PlayerTeleportedPacket(string Place, short CellX, short CellY) : IPacket
{
    public const byte PacketId = 81;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(CellX);
        writer.Write(CellY);
    }

    public static PlayerTeleportedPacket Read(ref SpanReadWrite reader) => new(
        Place: reader.ReadString(),
        CellX: reader.ReadInt16(),
        CellY: reader.ReadInt16());
}
