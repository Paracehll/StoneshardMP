using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Traps;

/// <summary>A follower to the place's owner: the viper trap under our player sprang (o_snake_trap's own spring), for
/// the owner to let the viper out there - the snakes are the owner's units (AreaUnits), not ones of ours the roster
/// would take away. Back from the owner to everyone there: the trap is sprung, so every game takes its copy out.</summary>
public readonly record struct SnakeTrapSprungPacket(string Place, double X, double Y) : IPacket
{
    public const byte PacketId = 100;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Place);
        writer.Write(X);
        writer.Write(Y);
    }

    public static SnakeTrapSprungPacket Read(ref SpanReadWrite reader)
        => new(reader.ReadString(), reader.ReadDouble(), reader.ReadDouble());
}
