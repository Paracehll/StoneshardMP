using System.IO;
using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Effects;

// An entry in the visual stream. Even a motion update is a complete snapshot: a
// player can join in the middle of a cast or miss a frame without needing a delta.
public interface IEffectUpdate
{
    byte Id { get; }
    int InstanceId { get; }
    void Write(ref SpanReadWrite writer);
}

public readonly record struct EffectBatchPacket(string Place, long Sequence, IEffectUpdate[] Updates) : IPacket
{
    public const byte PacketId = 119;
    // The largest entry is a sprite (50 bytes including its tag). Leave space for
    // the header and place name in one unfragmented LiteNetLib datagram.
    public const int Capacity = 16;
    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        if (Updates.Length is 0 or > Capacity)
            throw new InvalidDataException("Invalid effect batch size");
        writer.Write(Place);
        writer.Write(Sequence);
        writer.Write((byte)Updates.Length);
        foreach (var update in Updates)
        {
            writer.Write(update.Id);
            update.Write(ref writer);
        }
    }

    public static EffectBatchPacket Read(ref SpanReadWrite reader)
    {
        string place = reader.ReadString();
        long sequence = reader.ReadInt64();
        int count = reader.ReadByte();
        if (count is 0 or > Capacity || sequence <= 0)
            throw new InvalidDataException("Invalid effect batch");
        var updates = new IEffectUpdate[count];
        for (int i = 0; i < count; i++)
            updates[i] = reader.ReadByte() switch
            {
                EffectPacket.PacketId => EffectPacket.Read(ref reader),
                BeamPacket.PacketId => BeamPacket.Read(ref reader),
                DecalPacket.PacketId => DecalPacket.Read(ref reader),
                EffectEndPacket.PacketId => EffectEndPacket.Read(ref reader),
                _ => throw new InvalidDataException("Unknown effect type"),
            };
        return new(place, sequence, updates);
    }
}
