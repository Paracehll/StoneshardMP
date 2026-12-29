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
[assembly: HookScript(nameof(Scripts.scr_projectile_scan_tiles))]
[assembly: HookScript(nameof(Scripts.scr_throw))]
[assembly: HookScript(nameof(Scripts.scr_tile_get_instance))]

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
    // Whether a shot in flight may take a player standing on its line of fire as its target (the teamkill rule's
    // middle level and up - ServerSettings reads it off the choice). On, the game's own scan picks us as it picks
    // any unit; off, players are filtered out of
    // it - a shot aimed elsewhere passes them by, and a stray miss never swings onto one (an aim at the cell we stand
    // on still finds us: the game's own answer for an aimed target is returned past the scan either way).
    private readonly Func<bool> _playerIntercept;
    // (Diagnostic throttle: the tile-target resolver runs on every hover too, so a resolution onto one of ours is
    // said once a second per instance, not on every frame the cursor rests on one.)
    private readonly Dictionary<int, long> _tileTargetLogged = new();

    public TargetingSync(ModContext context, PlayerManager players, SummonSync summons, Func<bool> inSharedWorld,
        Func<bool> playerIntercept)
    {
        _players = players;
        _summons = summons;
        _inSharedWorld = inSharedWorld;
        _playerIntercept = playerIntercept;

        // scr_enemy_find_ally_target - used by many skills for ally/enemy targeting
        Scripts.scr_enemy_find_ally_target.After(context, call =>
        {
            if (!_inSharedWorld())
                return;
            FilterPlayerTargetsFromResult(call);
        });

        // scr_player_enemy_target_validate - the game runs a skill cast's target through it (and the ranged attack
        // is a skill of its own, o_skill_attack_mode_shot: its pre-shot event validates the aim the same way - a
        // melee attack isn't, and calls scr_attack straight). The game's own answer re-picks an enemy within the
        // call's range of the LOCAL player when the aim isn't one - but its pick counts only the enemies already
        // aggroed, and it knows no other player's stand-in, which is an o_enemy to the game and so a target like
        // any: with a stand-in in range and no aggroed enemy beside it, the cast locked the stand-in. Ours:
        // - What was AIMED at one of ours stands, whatever the cast: a shot at a chosen teammate is friendly fire
        //   (CombatSync resolves it against their real stats), not a lock to repair. (The re-pick below once took
        //   such aims for the game's own picks and swung them onto the nearest real enemy - a ranged attack on a
        //   player forced onto the nearest enemy: the skillCast check can't tell a deliberate aim from a pick, for
        //   the shot skill IS a skill. AutoTargetGuard skips the validate for our aims at the source; this guard
        //   stands them even where it doesn't run.)
        // - Otherwise - the game swung onto one of ours from an aim elsewhere - the nearest real enemy within the
        //   range takes it, whatever its temper; none in range, what was aimed at stands. Never "no target" (-4):
        //   the cast is already under way here, and a spell flown at -4 makes its birth with no target_x / target_y
        //   to discharge at - the game then crashes reading them (o_discharge_birth's User Defined 0, the moment
        //   the spell fires). (With AutoTargetGuard's isMobAgred standing our units "not aggroed", the game's own
        //   re-pick has none of ours to swing onto any more - this branch is the net under it.)
        Scripts.scr_player_enemy_target_validate.After(context, call =>
        {
            if (!_inSharedWorld() || call.Result.Kind != GmKind.Real || !IsMpUnit(call.Result))
                return;
            // (The aim was one of ours: it stands, be the answer the game's own or the validate skipped for it.)
            if (call.Args.Length > 0 && call.Args[0].Kind == GmKind.Real && IsMpUnit(call.Args[0]))
                return;
            double range = call.Args.Length > 1 && call.Args[1].Kind == GmKind.Real ? call.Args[1].AsReal : 9999.0;
            // (Kept first, as IsOursDeep: a script's self can be a handle that isn't an instance.)
            bool skillCast = Handles.Kept(call.Self) is { IsNone: false, Exists: true } self
                && Gm.ObjectIsAncestor(self.Get("object_index").AsInt, (int)GameObjectId.o_skill);
            if (skillCast && EnemyWithin(range) is { } enemy)
            {
                call.Result = enemy;
                return;
            }
            if (call.Args.Length > 0 && call.Args[0].Kind == GmKind.Real && call.Result.AsReal != call.Args[0].AsReal)
                call.Result = call.Args[0];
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

        // scr_projectile_scan_tiles - the units a missile, a throw or a skill's pick can land on, along the line of
        // fire: what a shot "locks onto" by itself, and what a stray miss is swung onto. Players out only when the
        // teamkill rule stands at none (no intercept level): then a shot whose aim was elsewhere must not swing onto one
        // of us standing near its line (the caller falls back to what was aimed at, or to the bare trajectory, as if
        // we weren't there), and a miss's deflection never picks us either. An aim at one of us is ours to keep
        // either way: it never goes through this scan - it's the caller's own target, passed past the scan and
        // returned as such.
        Scripts.scr_projectile_scan_tiles.After(context, call =>
        {
            if (!_inSharedWorld() || _playerIntercept() || call.Result.AsArray is not { } array)
                return;
            var kept = new List<GmValue>();
            int ours = 0;
            foreach (var item in array)
            {
                if (IsMpUnit(item))
                    ours++;
                else
                    kept.Add(item);
            }
            // (Diagnostics while the setting is new: everything the scan saw along the line of fire, ours named -
            // so a shot that finds one of us all the same says whether the scan ever saw us, and what it did with us.)
            // if (array.Length > 0)
            //     DevLog.Add($"projectile scan: {array.Length} on the line of fire, {ours} of ours "
            //         + (ours > 0 ? "passed by" : "- none of ours") + " (intercept off)");
            // (Only a result that lost someone is rebuilt - and the new array is the game's to keep: not disposed.)
            if (ours > 0)
                call.Result = GmArray.From(kept);
        });

        // scr_throw - every arrow, bolt and thrown thing is born here, its target its first argument: the one place
        // left where a shot's target can still be set right. The scan above already keeps players out of the game's
        // own swings when the intercept setting is off, but should a shot land on one of ours all the same (a path
        // unforseen, this hook not reached), it's put back on course here: what the caller aimed at comes as the
        // third argument, so a shot whose target is one of ours without having been aimed at one is re-aimed at
        // what was. An aim at one of ours stands - its first and third arguments are then the same instance, as
        // every caller of this passes the deliberate aim there. (The call is replaced to run on with the mended
        // argument: a before hook's plain argument edits don't reach the game's own run of the script.)
        Scripts.scr_throw.Before(context, call =>
        {
            if (!_inSharedWorld() || _playerIntercept() || call.Args.Length < 1 || call.Args[0].Kind != GmKind.Real
                || !IsMpUnit(call.Args[0]))
                return false;
            GmValue aim = call.Args.Length >= 3 ? call.Args[2] : call.Args[0];
            // (Who fired, and where everyone stands: the shooter's kind tells a player's own click from an enemy's
            // shot at one of us, and the target's grid cell against where it's drawn tells a stale grid entry from a
            // genuine aim at the cell it really holds.)
            Instance targetUnit = Instance.Of(call.Args[0]);
            // DevLog.Add($"shot by {ShotBy(call.Self)}: target is one of ours (id {(int)call.Args[0].AsReal}"
            //     + $", {UnitCell(targetUnit)}), aim id "
            //     + $"{(aim.Kind == GmKind.Real ? ((int)aim.AsReal).ToString() : "?")} (intercept off)");
            if (aim.Kind != GmKind.Real || aim.AsReal == call.Args[0].AsReal || aim.AsReal <= 0 || IsMpUnit(aim)
                || !Instance.Of(aim).Exists)
                return false;
            // DevLog.Add($"  -> the aim was elsewhere: shot re-aimed to id {(int)aim.AsReal}");
            call.Args[0] = aim;
            call.Result = Scripts.scr_throw.CallOriginal(call);
            return true;
        });

        // scr_tile_get_instance - the game's one tile-to-unit answer, the cursor's aim included: what a click resolves
        // to comes from here. Logged when it answers with one of ours (once a second per instance - the cursor rests
        // on a unit for many frames): the cell the game asked about against the cell the unit really holds says
        // whether an aim onto a player was aimed there (its own cell) or was swung onto it from elsewhere.
        Scripts.scr_tile_get_instance.After(context, call =>
        {
            if (!_inSharedWorld() || call.Result.Kind != GmKind.Real || call.Result.AsReal <= 0
                || !IsMpUnit(call.Result))
                return;
            int id = (int)call.Result.AsReal;
            long now = Environment.TickCount64;
            if (_tileTargetLogged.TryGetValue(id, out long seen) && now - seen < 1000)
                return;
            _tileTargetLogged[id] = now;
            double x = call.Args.Length > 0 ? call.Args[0].AsReal : -1;
            double y = call.Args.Length > 1 ? call.Args[1].AsReal : -1;
            double ox = call.Args.Length > 2 ? call.Args[2].AsReal : 0;
            double oy = call.Args.Length > 3 ? call.Args[3].AsReal : 0;
            // DevLog.Add($"tile target: asked at {x:0},{y:0} (cell {Math.Floor(x / 26) + ox:0}_{Math.Floor(y / 26) + oy:0})"
            //     + $" -> ours id {id}, {UnitCell(Instance.Of(call.Result))}");
        });
    }

    // (Diagnostics: who a shot's script ran as - the shooter - by its object and id, and where a unit stands: the
    // cell the grids give it against where it's drawn.)
    // private string ShotBy(Instance self)
    // {
    //     if (self.IsNone)
    //         return "?";
    //     int obj = self.Get("object_index").AsInt;
    //     double selfId = self.Get("id").AsReal;
    //     return $"object {obj} id {(int)selfId}";
    // }

    // private string UnitCell(Instance unit)
    // {
    //     if (unit.IsNone || !unit.Exists)
    //         return "gone";
    //     return $"cell {unit.Get("xx").AsReal:0}_{unit.Get("yy").AsReal:0}"
    //         + $", drawn at {unit.Get("draw_x").AsReal:0},{unit.Get("draw_y").AsReal:0}";
    // }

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
    /// Whether a result item names one of ours - a player (ours or a stand-in) or a player's summon.
    /// </summary>
    private bool IsMpUnit(GmValue item) => item.Kind == GmKind.Real && item.AsReal > 0
        && (IsMpPlayer(Instance.Of(item.AsReal)) || IsMpSummon(Instance.Of(item.AsReal)));

    // The nearest real enemy within the range of the local player (the origin the game's own validation measures
    // by): visible, not fleeing, not one of ours - aggroed or not, a shot at a calm one is the shot's to answer
    // for. None: null.
    private GmValue? EnemyWithin(double range)
    {
        Instance player = OurPlayer.Instance;
        if (player.IsNone || !player.Exists)
            return null;
        GmValue playerId = player.Get("id");
        GmValue? nearest = null;
        double nearestDistance = double.MaxValue;
        foreach (Instance enemy in Instances.All(GameObjectId.o_enemy))
        {
            if (!enemy.Exists || !enemy.Get("visible").AsBool || IsMpUnit(enemy.Get("id")))
                continue;
            GmValue state = enemy.Get("state");
            if (state.Kind == GmKind.String && state.AsString == "flee")
                continue;
            double distance = Game.CallScript("scr_tile_distance", default, playerId, enemy.Get("id")).AsReal;
            if (distance > range || distance >= nearestDistance)
                continue;
            nearestDistance = distance;
            nearest = enemy.Get("id");
        }
        return nearest;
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
            // (The game's own array, as the call returned it: read, never let go of here - it goes back to the game
            // as the call's result, and a let-go-of one stopped the game at the script boundary, "This game array
            // or struct was disposed", wherever one of these came back an array with a player around: crossing a
            // map onto another player's cell, a wormhole's pull.)
            if (call.Result.AsArray is not { } array)
                return;
            var kept = new List<GmValue>();
            bool filtered = false;
            foreach (var item in array)
            {
                if (IsMpUnit(item))
                    filtered = true;
                else
                    kept.Add(item);     // (Non-instance values and non-positive ids, e.g. -4 "no instance", as they are.)
            }
            // (Only a result that lost someone is rebuilt - and the new array is the game's to keep: not disposed.)
            if (filtered)
                call.Result = GmArray.From(kept);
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