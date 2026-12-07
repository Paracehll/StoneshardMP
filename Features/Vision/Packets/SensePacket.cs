using System;
using System.IO;
using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Vision;

/// <summary>What a player senses where they are: the place, and the units (by the place owner's sync ids) they see
/// right now or hear - a "?" hearing indicator stands over them. The others in the place mark the ones they have no
/// information of themselves with the game's own "?" (SenseSync).</summary>
public readonly record struct SensePacket(string Place, long[] Units) : IPacket
{
    public const byte PacketId = 80;
    private const int MaxUnits = 4000;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write((ushort)Units.Length);
        foreach (long unit in Units)
            writer.Write(unit);
    }

    public static SensePacket Read(ref SpanReadWrite reader)
    {
        string place = reader.ReadString();
        int count = reader.Read<ushort>();
        if (count > MaxUnits)
            throw new InvalidDataException("Too many units");
        var units = new long[count];
        for (int i = 0; i < count; i++)
            units[i] = reader.Read<long>();
        return new(place, units);
    }
}
