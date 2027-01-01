using System;
using System.Collections.Generic;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Areas;

// The owner (or the player alone here) runs the settlement. Followers' copies
// belong to AreaUnits until ownership changes hands.
public sealed class NpcSimulation
{
    // Village animals are excluded: the caravan coop uses the same chickens.
    private static readonly GameObjectId[] FolkObjects =
    {
        GameObjectId.o_village_standing, GameObjectId.o_village_patroller, GameObjectId.o_village_roaming,
    };

    private readonly ModContext _context;
    private readonly AreaOwnership _ownership;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    private readonly SliderSetting _level;
    private readonly Dictionary<int, bool> _folkOf = new();
    private readonly List<Cell> _players = new();
    private readonly List<NpcSimulationPolicy.Candidate> _candidates = new();
    private readonly List<Instance> _wake = new();
    private HashSet<Instance> _stoodDown = new(), _next = new();
    private bool _pending = true;
    private int _turnsSize = -1;
    private double _loggedLevel = double.NaN;

    public NpcSimulation(ModContext context, AreaOwnership ownership, Session session, Func<bool> inSharedWorld,
        SliderSetting level)
    {
        _context = context;
        _ownership = ownership;
        _session = session;
        _inSharedWorld = inSharedWorld;
        _level = level;
        new NpcRainGuard(context, () => inSharedWorld() && HasFolk(), IsFolk);

        // GameClock.Tick can run the units immediately after PassWorld, before
        // another frame. Apply the new selection synchronously at that boundary.
        Turns.OnTurn(context, () =>
        {
            _pending = true;
            Tick();
        });
        level.Changed += _ => _pending = true;
        ownership.Changed += (_, _) =>
        {
            _turnsSize = -1;
            _pending = true;
        };
        Rooms.OnEntered(context, _ => _pending = true);
        Rooms.OnLeaving(context, _ =>
        {
            _stoodDown.Clear();
            _next.Clear();
            _turnsSize = -1;
            _pending = false;
        });
        SaveData.OnSaving(context, _ =>
        {
            // Never persist a temporary AI pause. A follower keeps its bindings
            // intact until AreaUnits releases them on a change of owner.
            if (_ownership.Role != AreaRole.Follower && _stoodDown.Count > 0)
            {
                RestoreAll();
                _pending = true;
            }
        });
    }

    public string DevSummary => $"level {_level.Value:0.##}, {_stoodDown.Count} stood down";

    // Between turns a frame only has work when a setting, save or room/owner
    // change requires it, or an unsafe turn-list edit had to wait.
    public void Tick()
    {
        if (!_pending || !_inSharedWorld() || _ownership.Role == AreaRole.Follower)
            return;
        if ((_level.Value >= 0.999 && _stoodDown.Count == 0) || !Gm.InGame)
        {
            _pending = false;
            return;
        }
        if (Rooms.IsChanging)
            return;
        Profiler.Measure(_context, "npc simulation", Evaluate);
    }

    public void Clear()
    {
        RestoreAll();
        _folkOf.Clear();
        _loggedLevel = double.NaN;
    }

    private void Evaluate()
    {
        Instance player = StoneForge.Player.Instance;
        if (player.IsNone || player.Get("enemy_iteration").AsInt != 0)
            return;
        _pending = false;
        double level = _level.Value;
        if (level >= 0.999 || !HasFolk())
        {
            RestoreAll();
            return;
        }

        // Use the live local cell (the player may have just moved) and the cells
        // remote clients report. Their off-screen stand-ins can be stale.
        _players.Clear();
        _players.Add(Units.CellOf(player));
        if (OurPlayer.Place is { } here)
            foreach (RemotePlayer remote in _session.Players)
                if (remote.State is { } state && state.Place == here)
                    _players.Add(state.Cell);

        Instance clock = Game.CallBuiltin("instance_find", (int)GameObjectId.o_time_controller, 0);
        int period = !clock.IsNone && clock.Get("time_period") is { Kind: GmKind.Real } time ? time.AsInt : -1;
        int fighting = 0;
        _candidates.Clear();
        foreach (Instance npc in Instances.All(GameObjectId.o_enemy))
        {
            if (!IsFolk(npc.Get("object_index").AsInt))
                continue;
            // An NPC disabled by the game itself can't use a slot and must
            // never be woken by this feature.
            if (!_stoodDown.Contains(npc) && !npc.Get("ai_is_on").AsBool)
                continue;
            string state = npc.Get("state").AsString;
            // Hidden copies need turns to count down transfer_delay and reappear
            // through the door. They neither consume a slot nor compete for one.
            if (state == "transition" || npc.Get("image_yscale") is { IsUndefined: false, AsReal: 0 })
                continue;
            if (NpcSimulationPolicy.Fighting(state, npc.Get("is_player_enemy").AsBool))
            {
                fighting++;
                continue;
            }
            bool pendingWork = (state is "idle" or "move_to_work") && HasIndoorTarget(npc, period);
            _candidates.Add(new(npc.Id, pendingWork, NearestPlayer(Units.CellOf(npc))));
        }

        int active = NpcSimulationPolicy.SelectActive(_candidates, fighting, level);
        Apply(active);
        if (_loggedLevel != level)
        {
            _loggedLevel = level;
            _context.Log($"NPC simulation {level:0%}: {active + fighting}/{_candidates.Count + fighting} visible villagers active.");
        }
    }

    // scr_timezone_behaviour_npc uses the current period's target. An empty
    // schedule or missing door must not keep an idle copy ahead of everyone else.
    private static bool HasIndoorTarget(Instance npc, int period)
    {
        if (period < 0 || !NpcSimulationPolicy.Indoor(npc.Get("myfloor_counter").AsString))
            return false;
        using GmArray? targets = npc.Get("target_array").AsArray;
        return targets != null && period < targets.Length && Instance.Of(targets[period]).Exists;
    }

    private int NearestPlayer(Cell cell)
    {
        int nearest = int.MaxValue;
        foreach (Cell player in _players)
            nearest = Math.Min(nearest, cell.DistanceTo(player));
        return nearest;
    }

    private void Apply(int active)
    {
        _next.Clear();
        bool paused = false;
        for (int i = active; i < _candidates.Count; i++)
        {
            Instance npc = Instance.FromId(_candidates[i].Id);
            // A hit or panic can switch AI back on between turns.
            if (!_stoodDown.Contains(npc) || npc.Get("ai_is_on").AsBool)
            {
                npc["ai_is_on"] = false;
                paused = true;
            }
            _next.Add(npc);
        }
        // As in AreaUnits, avoid walking the entire native turn list again
        // when nobody was paused and the game hasn't added any turns.
        if (_next.Count > 0 && (paused || _turnsSize < 0 || Units.TurnsCount() != _turnsSize))
        {
            Units.RemoveFromTurns(_next.Contains, betweenTurnsOnly: true);
            _turnsSize = Units.TurnsCount();
        }

        _wake.Clear();
        foreach (Instance npc in _stoodDown)
            if (!_next.Contains(npc) && npc.Exists)
                _wake.Add(npc);
        if (_wake.Count > 0 && !Units.ReturnToTurns(_wake))
        {
            _next.UnionWith(_wake);
            _pending = true;
        }
        (_stoodDown, _next) = (_next, _stoodDown);
    }

    private void RestoreAll()
    {
        if (_stoodDown.Count == 0 || Units.ReturnToTurns(_stoodDown))
            _stoodDown.Clear();
        else
            _pending = true;
    }

    private static bool HasFolk()
    {
        foreach (GameObjectId kind in FolkObjects)
            if (Gm.InstanceExists(kind))
                return true;
        return false;
    }

    private bool IsFolk(int obj)
    {
        if (_folkOf.TryGetValue(obj, out bool folk))
            return folk;
        foreach (GameObjectId kind in FolkObjects)
            if (obj == (int)kind || Gm.ObjectIsAncestor(obj, (int)kind))
                return _folkOf[obj] = true;
        return _folkOf[obj] = false;
    }
}
