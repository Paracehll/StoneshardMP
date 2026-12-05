using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

// Host to everyone: the rules of this game as the host's settings have them - whether players may harm players
// ("Allow teamkill"), whether a shot in flight may take a player on its line of fire as its target ("Player
// intercept projectiles"), whether only one player at a time may have a container open ("Enable Container
// Mutex Lock"), and how many turns a player's dropped things last on the ground before the world clears each
// one (-1: never; "Player item retention"). All are the server's to set, so every game runs them as the host
// has them; the host sends this when a setting changes and to each player as they join (ServerSettings).
public readonly record struct HostSettingsPacket(bool AllowTeamkill, bool PlayerInterceptProjectiles,
    bool ContainerMutex, int ItemRetention) : IPacket
{
    public const byte PacketId = 83;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(AllowTeamkill);
        writer.Write(PlayerInterceptProjectiles);
        writer.Write(ContainerMutex);
        writer.Write(ItemRetention);
    }

    public static HostSettingsPacket Read(ref SpanReadWrite reader) => new(
        AllowTeamkill: reader.ReadBoolean(),
        PlayerInterceptProjectiles: reader.ReadBoolean(),
        ContainerMutex: reader.ReadBoolean(),
        ItemRetention: reader.ReadInt32());
}
