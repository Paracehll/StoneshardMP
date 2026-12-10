using StoneshardMP.Memory;
using StoneshardMP.Net.Packets;

namespace StoneshardMP.Features.Combat;

/// <summary>Follower to the place's owner: the game asked one of the owner's units (its sync id, AreaUnits) to turn on
/// the players (scr_npc_transition_to_enemy) or to take its attack state (scr_stateAttackAbs) in the follower's game -
/// a dialogue's "(Fight)" and its kin run both on the follower's copy of the unit, whose AI is off. The transition
/// refuses a unit without AI outright, so there nothing happened at all. The owner runs the same call, in the order
/// they were asked, on the real unit, where the fight begins as it would have here.</summary>
public readonly record struct UnitEnemyStatePacket(long UnitId, byte Kind, bool Argument) : IPacket
{
    public const byte Transition = 0, AttackState = 1;

    public const byte PacketId = 92;

    public byte Id => PacketId;

    public void Write(ref SpanReadWrite writer)
    {
        writer.Write(UnitId);
        writer.Write(Kind);
        writer.Write(Argument);
    }

    public static UnitEnemyStatePacket Read(ref SpanReadWrite reader) => new(
        UnitId: reader.Read<long>(),
        Kind: reader.Read<byte>(),
        Argument: reader.ReadBoolean());
}
