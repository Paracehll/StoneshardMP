using System;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Areas;
using StoneshardMP.Net;

// The game's two ways of turning an NPC on the players, as the story's dialogue fights make them - the thief's
// "(Fight)" and every script like it runs scr_npc_transition_to_enemy, then scr_stateAttackAbs, on the NPC:
// hooked to have them asked of the unit that really is there.
[assembly: HookScript(nameof(Scripts.scr_npc_transition_to_enemy))]
[assembly: HookScript(nameof(Scripts.scr_stateAttackAbs))]

namespace StoneshardMP.Features.Combat;

// A story fight a dialogue starts runs its two calls in the talking player's game, on their copy of the NPC. On
// the place's owner that copy is the real unit's stand-in for the call's word to be the owner's to run - but on a
// follower the copy IS theirs, with its AI off, and scr_npc_transition_to_enemy refuses a unit without AI outright:
// the call, and with it the whole fight, came to nothing. The NPC stayed friendly on the owner's screen, and the
// follower's player stood in no battle the game counted (the thief of the winery's stolen wine, its confrontation
// at the camp). So a follower's ask on one of the owner's copies goes to the owner (UnitEnemyStatePacket), which
// runs it on the real unit as the game would have - the transition, then the attack state, in the order they were
// asked. From there it's every battle's way: the roster (AreaUnits) carries the state it made - hostile, attacking -
// back to the copies, and each player's game counts the fight as its own (TurnRounds).
public sealed class EnemyTransitions
{
    private readonly ModContext _context;
    private readonly Session _session;
    private readonly AreaUnits _areaUnits;
    private readonly AreaOwnership _ownership;
    private readonly Func<bool> _inSharedWorld;
    // Owner: running a follower's ask (its effect on their copy was their game's own to have).
    private bool _replaying;

    public EnemyTransitions(ModContext context, Session session, AreaUnits areaUnits, AreaOwnership ownership,
        Func<bool> inSharedWorld)
    {
        _context = context;
        _session = session;
        _areaUnits = areaUnits;
        _ownership = ownership;
        _inSharedWorld = inSharedWorld;
        Scripts.scr_npc_transition_to_enemy.Before(context, call => Forward(call, UnitEnemyStatePacket.Transition));
        Scripts.scr_stateAttackAbs.Before(context, call => Forward(call, UnitEnemyStatePacket.AttackState));
        session.On<UnitEnemyStatePacket>(Receive);
    }

    // Follower: the game's ask on one of the owner's copies - told to the owner, for the real one. Left as it is
    // here: the transition refuses the copy anyway, and the attack state the other puts on it is this game's own
    // word of the fight it was promised, till the owner's roster confirms it or takes it back.
    private bool Forward(ScriptCall call, byte kind)
    {
        if (_replaying || MarkStrikes.Striking || !_inSharedWorld() || _ownership.Role != AreaRole.Follower
            || _areaUnits.Applying || call.Self.IsNone || !call.Self.Exists
            || _areaUnits.OwnerIdOf(call.Self) is not { } unitId)
            return false;
        // Both scripts read a bare call's argument as true (argument0 == undefined): so does a real not zero - or none.
        bool argument = call.Args.Length == 0 || call.Args[0].Kind != GmKind.Real || call.Args[0].AsReal != 0;
        _session.Send(new UnitEnemyStatePacket(unitId, kind, argument), _ownership.Owner);
        _context.Log($"{Say(kind)} asked of unit {unitId} - to the owner");
        return false;
    }

    // Owner: the ask, run on the real unit as the game runs its own.
    private void Receive(RemotePlayer from, UnitEnemyStatePacket packet)
    {
        if (!_inSharedWorld() || _ownership.Role != AreaRole.Owner || !_ownership.Others.Contains(from.Slot))
            return;
        Instance unit = _areaUnits.UnitOf(packet.UnitId);
        if (unit.IsNone || !unit.Exists)
            return;
        string script = packet.Kind == UnitEnemyStatePacket.Transition
            ? Scripts.scr_npc_transition_to_enemy.Name
            : Scripts.scr_stateAttackAbs.Name;
        _replaying = true;
        try { Game.CallScript(script, unit, packet.Argument); }
        finally { _replaying = false; }
        _context.Log($"{from.Name}'s {Say(packet.Kind)} of unit {packet.UnitId}: run here");
    }

    private static string Say(byte kind) => kind == UnitEnemyStatePacket.Transition ? "Turn to enemy" : "Attack state";
}
