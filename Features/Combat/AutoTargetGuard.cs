using System;
using StoneForge;
using StoneshardMP.Features.Players;

[assembly: HookScript(nameof(Scripts.scr_isMobAgred))]
[assembly: HookScript(nameof(Scripts.scr_unit_target_is_ally))]
// (scr_player_enemy_target_validate is hooked here too, but declared in TargetingSync.cs, which hooks it as
// well - an assembly attribute may stand in several files, as scr_globaltile_set's does.)

namespace StoneshardMP.Features.Combat;

// PR #99 (L-Gardenia, fix/friendly-fire), the part that keeps auto-targeting off teammates, extracted from its
// FriendlyFire: the game's own predicates answered so a stand-in never qualifies as a target at all - beside
// TargetingSync, which can only mend the picks' results once made. Three answers, as the PR has them:
//
// - scr_isMobAgred: a stand-in (or a summon's) is never "aggroed". The game's re-pick of a target
//   (scr_player_enemy_target_validate's nearest-enemy pick) counts only enemies already aggroed, so a teammate
//   never enters its candidate set - where TargetingSync mends the pick afterwards, and only when a real enemy
//   stands within the skill's range: none, and what the game picked stood (the lock that still hit teammates).
// - scr_unit_target_is_ally: to the player, a stand-in (or summon) is an ally - so scr_unit_target_is_enemy
//   (its negation) says false, and the nearest-enemy aiming leaves them alone. Asked the other way round - an
//   enemy about a stand-in - the game's own answer stands: the enemy AI still goes for them. (TargetingSync's
//   force-false of scr_unit_target_is_enemy says false to every asker.)
// - o_distracting_shot_Alarm_0: Distracting Shot's own nearest-enemy pick takes any non-Unbreakable, non-NPC
//   unit and asks none of the scripts above - so stand-ins are marked NPCs just for the pick
//   (is_o_NPC_ancestor), and unmarked after: nothing reads a stand-in's fields while marked, because the pick
//   skips them. (A standing flag would have the damage scripts read NPC fields the stand-in doesn't have and
//   crash - the PR's reason for the around-the-pick marking.)
//
// The PR's fourth hook, scr_player_enemy_target_validate, is the complement: when what's aimed at IS one of
// ours, the validate's own run is skipped and the aim handed back as it came - which keeps the game's re-pick
// (emptied of stand-ins by isMobAgred just above) from answering -4 "no target" where TargetingSync's repair
// looks only at a stand-in result, never a -4 one. (In the PR it's also what makes attacking a teammate on
// purpose work.)
public sealed class AutoTargetGuard
{
    private readonly PlayerManager _players;
    private readonly Func<bool> _inSharedWorld;

    public AutoTargetGuard(ModContext context, PlayerManager players, Func<bool> inSharedWorld)
    {
        _players = players;
        _inSharedWorld = inSharedWorld;

        Scripts.scr_isMobAgred.Before(context, call =>
        {
            if (!_inSharedWorld() || call.Args.Length < 1 || call.Args[0].Kind != GmKind.Real)
                return false;
            Instance unit = Instance.Of(call.Args[0]);
            if (!unit.Exists || !IsMpUnit(unit))
                return false;
            // DevLog.Add($"auto-target: aggro of {Gm.ObjectGetName(unit.Get("object_index").AsInt)} said false");
            call.Result = false;
            return true;
        });

        Scripts.scr_unit_target_is_ally.Before(context, call =>
        {
            if (!_inSharedWorld() || call.Args.Length < 2
                || call.Args[0].Kind != GmKind.Real || call.Args[1].Kind != GmKind.Real)
                return false;
            Instance a = Instance.Of(call.Args[0]);
            Instance b = Instance.Of(call.Args[1]);
            if (!a.Exists || !b.Exists)
                return false;
            bool aPlayer = Handles.IsPlayerObject(a.Get("object_index").AsInt);
            bool bPlayer = Handles.IsPlayerObject(b.Get("object_index").AsInt);
            if ((aPlayer && IsMpUnit(b)) || (bPlayer && IsMpUnit(a)))
            {
                // DevLog.Add($"auto-target: {Gm.ObjectGetName(a.Get("object_index").AsInt)} / "
                //     + $"{Gm.ObjectGetName(b.Get("object_index").AsInt)} are allies");
                call.Result = true;
                return true;
            }
            return false;
        });

        Scripts.scr_player_enemy_target_validate.Before(context, call =>
        {
            if (!_inSharedWorld() || !Gm.InGame || call.Args.Length < 1 || call.Args[0].Kind != GmKind.Real)
                return false;
            Instance target = Instance.Of(call.Args[0]);
            if (target.IsNone || !target.Exists || !IsMpUnit(target))
                return false;
            // DevLog.Add($"auto-target: an aim at {Gm.ObjectGetName(target.Get("object_index").AsInt)}"
            //     + " stands, the validate skipped");
            call.Result = call.Args[0];
            return true;
        });

        // (Marked only around the pick: the bool kept here, so the world going unshared in between can't leave
        // the flag standing on a stand-in.)
        bool marked = false;
        context.OnCode("gml_Object_o_distracting_shot_Alarm_0",
            before: (_, _) =>
            {
                if (_inSharedWorld())
                {
                    MarkStandInsNpc(true);
                    marked = true;
                }
                return false;
            },
            after: (_, _) =>
            {
                if (!marked)
                    return;
                marked = false;
                MarkStandInsNpc(false);
            });
    }

    // Every stand-in marked (or unmarked) an NPC, just around Distracting Shot's pick: the other players' here -
    // not a summon's (the PR's mark; a summon is kept out of the picks by isMobAgred above, and TargetingSync
    // filters them from the picking scripts' results).
    private void MarkStandInsNpc(bool on)
    {
        foreach (Instance unit in Instances.All(_players.ObjectIndex))
            if (unit.Exists && IsStandIn(unit))
                unit["is_o_NPC_ancestor"] = on;
    }

    // A player's stand-in (mp_slot, no mp_summon).
    private bool IsStandIn(Instance unit)
        => !unit.Get("mp_slot").IsUndefined && unit.Get("mp_summon").IsUndefined;

    // A stand-in or a summon's stand-in: everything of the party's the game may otherwise take for a target.
    private bool IsMpUnit(Instance unit)
        => !unit.Get("mp_slot").IsUndefined || !unit.Get("mp_summon").IsUndefined;
}
