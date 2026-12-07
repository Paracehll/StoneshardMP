using System;
using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Npcs;

/// <summary>A word of an NPC's world data (its entry by id_name in the settlement at TileX, TileY) as one player's
/// game set it: Key, and Value as text - or nothing, when the word was taken back (scr_npc_delete_global_info). To
/// everyone (a client's goes through the host); each game writes its own and tells its NPC.</summary>
public readonly record struct NpcDataPacket(short TileX, short TileY, string Npc, string Key, string? Value) : IPacket
{
    public const byte PacketId = 85;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(TileX);
        writer.Write(TileY);
        writer.Write(Npc);
        writer.Write(Key);
        writer.Write(Value != null ? (byte)1 : (byte)0);
        if (Value != null)
            writer.Write(Value);
    }

    public static NpcDataPacket Read(ref SpanReadWrite reader)
        => new(reader.Read<short>(), reader.Read<short>(), reader.ReadString(), reader.ReadString(),
            reader.ReadByte() == 1 ? reader.ReadString() : null);
}
