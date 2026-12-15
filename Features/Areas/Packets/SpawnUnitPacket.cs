using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Areas;

/// <summary>A unit made in a follower's game alone (AreaUnits): our own logic here let one out (a hive's
/// defenders, hatched or summoned in our game on a copy) that the place's owner doesn't have. Object by name
/// (no asset IDs cross the wire), at the cell it was made in - the owner makes it there as the game makes its
/// own, and its roster then binds ours to it.</summary>
public readonly record struct SpawnUnitPacket(string Place, string Object, int CellX, int CellY) : IPacket
{
    public const byte PacketId = 107;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(Object);
        writer.Write(CellX);
        writer.Write(CellY);
    }

    public static SpawnUnitPacket Read(ref SpanReadWrite reader) => new(
        Place: reader.ReadString(),
        Object: reader.ReadString(),
        CellX: reader.ReadInt32(),
        CellY: reader.ReadInt32());
}
