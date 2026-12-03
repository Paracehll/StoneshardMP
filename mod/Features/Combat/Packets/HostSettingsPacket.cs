using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

// Host to everyone: the rules of this game as the host's settings have them - whether players may harm players
// ("Allow teamkill") and whether a shot in flight may take a player on its line of fire as its target ("Player
// intercept projectiles"). Both are the server's to set, so every game runs them as the host has them; the host
// sends this when a setting changes and to each player as they join (ServerSettings).
public readonly record struct HostSettingsPacket(bool AllowTeamkill, bool PlayerInterceptProjectiles) : IPacket
{
    public const byte PacketId = 83;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(AllowTeamkill);
        writer.Write(PlayerInterceptProjectiles);
    }

    public static HostSettingsPacket Read(ref SpanReadWrite reader) => new(
        AllowTeamkill: reader.ReadBoolean(),
        PlayerInterceptProjectiles: reader.ReadBoolean());
}
