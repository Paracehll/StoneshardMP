using System;
using System.Collections.Generic;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Features.Summons;

// Hooks for targeting scripts to exclude multiplayer players (both local and remote) from auto-targeting.
// Skills like Distracting Shot and summons like Mana Crystal must not target other players or their stand-ins.
[assembly: HookScript(nameof(Scripts.scr_enemy_find_ally_target))]
[assembly: HookScript(nameof(Scripts.scr_player_enemy_target_validate))]
[assembly: HookScript(nameof(Scripts.scr_enemy_count_around))]
[assembly: HookScript(nameof(Scripts.scr_unit_target_is_enemy))]
[assembly: HookScript(nameof(Scripts.scr_enemy_find_target_tile_new))]

namespace StoneshardMP.Features.Combat;

/// <summary>
/// Handles excluding multiplayer players from skill/summon targeting.
/// Works regardless of friendly fire setting (future feature).
/// </summary>
public sealed class TargetingSync
{
    private readonly PlayerManager _players;
    private readonly SummonSync _summons;
    private readonly Func<bool> _inSharedWorld;

    public TargetingSync(ModContext context, PlayerManager players, SummonSync summons, Func<bool> inSharedWorld)
    {
        _players = players;
        _summons = summons;
        _inSharedWorld = inSharedWorld;

        // scr_enemy_find_ally_target - used by many skills for ally/enemy targeting
        Scripts.scr_enemy_find_ally_target.After(context, call =>
        {
            if (!_inSharedWorld())
                return;
            FilterPlayerTargetsFromResult(call);
        });

        // scr_player_enemy_target_validate - used by Distracting Shot and auto-targeting skills
        Scripts.scr_player_enemy_target_validate.After(context, call =>
        {
            if (!_inSharedWorld())
                return;
            FilterPlayerTargetsFromResult(call);
        });

        // scr_enemy_count_around - used by Mana Crystal and other summons for target selection
        Scripts.scr_enemy_count_around.After(context, call =>
        {
            if (!_inSharedWorld())
                return;
            FilterPlayerTargetsFromResult(call);
        });

        // scr_unit_target_is_enemy - core enemy validation (returns bool)
        Scripts.scr_unit_target_is_enemy.After(context, call =>
        {
            if (!_inSharedWorld())
                return;
            // This returns a bool, so we need to check if the target (arg0) is a player
            // and if so, force the result to false
            if (call.Args.Length >= 1 && call.Args[0].Kind == GmKind.Real)
            {
                int targetId = (int)call.Args[0].AsReal;
                if (targetId > 0)
                {
                    Instance target = Instance.Of(targetId);
                    if (IsMpPlayer(target) || IsMpSummon(target))
                    {
                        call.Result = false;
                    }
                }
            }
        });

        // scr_enemy_find_target_tile_new - another targeting function used by enemies
        Scripts.scr_enemy_find_target_tile_new.After(context, call =>
        {
            if (!_inSharedWorld())
                return;
            FilterPlayerTargetsFromResult(call);
        });
    }

    /// <summary>
    /// Checks if an instance is a multiplayer player (local or remote stand-in).
    /// </summary>
    private bool IsMpPlayer(Instance unit)
    {
        if (unit.IsNone || !unit.Exists)
            return false;

        int obj = unit.Get("object_index").AsInt;

        // Local player (o_player or its descendants)
        if (Handles.IsPlayerObject(obj))
            return true;

        // Remote player stand-in (has mp_slot but not mp_summon)
        if (!unit.Get("mp_slot").IsUndefined && unit.Get("mp_summon").IsUndefined)
            return true;

        return false;
    }

    /// <summary>
    /// Checks if an instance is a player's summon (has mp_summon).
    /// </summary>
    private bool IsMpSummon(Instance unit)
    {
        if (unit.IsNone || !unit.Exists)
            return false;

        return !unit.Get("mp_summon").IsUndefined;
    }

    /// <summary>
    /// Filters player targets from the result of targeting functions.
    /// Handles both single target (real) and array of targets.
    /// </summary>
    private void FilterPlayerTargetsFromResult(ScriptCall call)
    {
        // The result could be an array of targets or a single target
        if (call.Result.Kind == GmKind.Array)
        {
            using GmArray? array = call.Result.AsArray;
            if (array is null)
                return;

            var filtered = new List<GmValue>();

            foreach (var item in array)
            {
                if (item.Kind == GmKind.Real)
                {
                    int targetId = (int)item.AsReal;
                    if (targetId > 0)
                    {
                        Instance target = Instance.Of(targetId);
                        if (!IsMpPlayer(target) && !IsMpSummon(target))
                        {
                            filtered.Add(item);
                        }
                    }
                    else
                    {
                        // Keep non-positive ids (e.g. -4 "no instance") as-is
                        filtered.Add(item);
                    }
                }
                else
                {
                    // Keep non-instance values as-is
                    filtered.Add(item);
                }
            }

            // Replace the array with filtered version
            using GmArray newArray = GmArray.From(filtered.ToArray());
            call.Result = newArray;
        }
        else if (call.Result.Kind == GmKind.Real)
        {
            int targetId = (int)call.Result.AsReal;
            if (targetId > 0)
            {
                Instance target = Instance.Of(targetId);
                if (IsMpPlayer(target) || IsMpSummon(target))
                {
                    // Return no target (-4 in GML, which represents "no instance")
                    call.Result = -4;
                }
            }
        }
    }
}