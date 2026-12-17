using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.World;

/// <summary>To everyone, when a player opens the world map: the sender's whole explored map - every tile it has
/// uncovered and every it has charted - as x, y pairs, each grid's count first. The others put on what theirs
/// lack (MapFogSync: a delta's dropped moment - a room loading, a lost packet - left a gap for good, the whole
/// grids going by each other here fill it), and the host answers with its own whole grids to the one who asked:
/// every delta's destination, so everyone's exploration put together, the opener's map completed with all of it.</summary>
public readonly record struct MapSyncPacket(ushort[] Fog, ushort[] Paper) : IPacket
{
    public const byte PacketId = 111;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        WriteCells(ref writer, Fog);
        WriteCells(ref writer, Paper);
    }

    public static MapSyncPacket Read(ref SpanReadWrite reader) => new(ReadCells(ref reader), ReadCells(ref reader));

    private static void WriteCells(ref SpanReadWrite writer, ushort[] cells)
    {
        writer.Write(cells.Length);
        foreach (ushort cell in cells)
            writer.Write(cell);
    }

    private static ushort[] ReadCells(ref SpanReadWrite reader)
    {
        int count = reader.Read<int>();
        var cells = new ushort[count];
        for (int i = 0; i < count; i++)
            cells[i] = reader.Read<ushort>();
        return cells;
    }
}