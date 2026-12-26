using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

// Host to everyone: the rules of this game as the host's settings have them - the teamkill rule ("Teamkill":
// 0 none - players can't be harmed and are transparent to shots not aimed at them, 1 players block projectiles -
// a shot in flight may take a player on its line of fire as its target, 2 enable teamkill - players are targets
// like any enemy, taking the shots of level 1 with it), whether only one player at a time may have a container
// open ("Enable Container Mutex Lock"), how many turns a player's dropped things last on the ground before the
// world clears each one (-1: never; "Player item retention"), whether a turn-burning status effect holds play in
// the turn phase ("Status effects force turns"), the day's length and the long statuses' lengths in turns ("Day
// length", "Status length"), how those two lengths are set ("Turn multiplier": 0 automatic - each is the count of
// players in the world now - or 1 manual, the lengths as they stand), how much of what players sense is
// shared ("Shared intel": 0 none, or 1 partial - a "?" over what another player sees), whether a bed only
// takes the host's sleep ("Only the host can sleep"), how much of a settlement's folk is simulated at
// once ("NPC simulation": 0.1-1.0, 1.0 all of them - the game's own way), how long (in seconds) a
// player in a shared round may go without acting before they're skipped (-1: never; "Turn timeout"), and how
// long (in days) places take to respawn (-1: the game's own tables - a settlement 3 hours, a point of interest
// 4 to 28 days by how wild it stands; N every place the game respawns taking N days, 0 respawning it the
// moment it's entered again; "POI update time").
// All are the server's to
// set, so every game runs them as the host has them; the host sends this when a setting changes and to each
// player as they join (ServerSettings).
public readonly record struct HostSettingsPacket(int AllowTeamkill,
    bool ContainerMutex, int ItemRetention, bool DotForcesTurns, float DayLength, float StatusLength,
    int TurnMultiplier, int SharedIntel, bool HostOnlySleep, float NpcSimulation, int TurnTimeout, int PoiUpdateTime) : IPacket
{
    public const byte PacketId = 83;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(AllowTeamkill);
        writer.Write(ContainerMutex);
        writer.Write(ItemRetention);
        writer.Write(DotForcesTurns);
        writer.Write(DayLength);
        writer.Write(StatusLength);
        writer.Write(TurnMultiplier);
        writer.Write(SharedIntel);
        writer.Write(HostOnlySleep);
        writer.Write(NpcSimulation);
        writer.Write(TurnTimeout);
        writer.Write(PoiUpdateTime);
    }

    public static HostSettingsPacket Read(ref SpanReadWrite reader) => new(
        AllowTeamkill: reader.ReadInt32(),
        ContainerMutex: reader.ReadBoolean(),
        ItemRetention: reader.ReadInt32(),
        DotForcesTurns: reader.ReadBoolean(),
        DayLength: reader.ReadSingle(),
        StatusLength: reader.ReadSingle(),
        TurnMultiplier: reader.ReadInt32(),
        SharedIntel: reader.ReadInt32(),
        HostOnlySleep: reader.ReadBoolean(),
        NpcSimulation: reader.ReadSingle(),
        TurnTimeout: reader.ReadInt32(),
        PoiUpdateTime: reader.ReadInt32());
}
