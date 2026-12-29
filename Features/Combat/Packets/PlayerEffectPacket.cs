using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

// A player to their target: a spell or skill put a status effect (a stun, a burn, a debuff) on your stand-in;
// your real character takes it. The effect's name is the game's object name (o_db_...), as the unit effects go
// between games (UnitEffectPacket). FromUnit says whose hand dealt it: the place's own (PvE - taken whatever
// the teamkill setting is, as the stand-in's hits are), or one of us (sent only by a player whose teamkill
// setting is on, and refused by a receiver whose setting is off: harm is what teamkill permits).
public readonly record struct PlayerEffectPacket(string Effect, float Duration, float Stage, bool Refresh, bool FromUnit, long SummonId) : IPacket
{
    public const byte PacketId = 82;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(Effect);
        writer.Write(Duration);
        writer.Write(Stage);
        writer.Write(Refresh);
        writer.Write(FromUnit);
        writer.Write(SummonId);
    }

    public static PlayerEffectPacket Read(ref SpanReadWrite reader) => new(
        Effect: reader.ReadString(),
        Duration: reader.ReadSingle(),
        Stage: reader.ReadSingle(),
        Refresh: reader.ReadBoolean(),
        FromUnit: reader.ReadBoolean(),
        SummonId: reader.Read<long>());
}
