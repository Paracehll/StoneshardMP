using System;
using System.IO;
using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Areas;

/// <summary>What changed in an area's units since the roster last went out: each unit new or changed, as its roster
/// entry (the full roster's shape, AreaUnitsPacket), and the sync ids of units the owner has no more. A follower
/// without the roster behind the changes asks for it with <see cref="UnitsResyncPacket"/>, and the owner answers
/// with the full roster; from then on only the changes travel.</summary>
public readonly record struct AreaUnitsDeltaPacket(string Place, string ChangedJson, long[] Removed) : IPacket
{
    public const byte PacketId = 97;
    private const int MaxRemoved = 4000;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(ChangedJson);
        writer.Write((ushort)Removed.Length);
        foreach (long id in Removed)
            writer.Write(id);
    }

    public static AreaUnitsDeltaPacket Read(ref SpanReadWrite reader)
    {
        string place = reader.ReadString();
        string changed = reader.ReadString();
        int count = reader.Read<ushort>();
        if (count > MaxRemoved)
            throw new InvalidDataException("Too many removed units");
        var removed = new long[count];
        for (int i = 0; i < count; i++)
            removed[i] = reader.Read<long>();
        return new(place, changed, removed);
    }
}
