using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;
using StoneshardMP.Features.Players;
using StoneshardMP.Net;

namespace StoneshardMP.Features.Areas;

// How much of a settlement's folk is simulated at once - the host's "NPC simulation" rule (ServerSettings). A town's
// folk live their whole lives whether anyone watches or not: every world turn walks each of them through its work,
// its schedule and its sleep (scr_npc_work, o_village_standing's do_peasant_work), and a crowded settlement costs
// that on every player's move. At 1.0 - the default - they all do, as the game always has. Lower, only that share
// acts together: the ones nearest a player kept at it first (a client's word of where they are counts even while
// their stand-in is off our screen), the rest stood down where they stand - their AI off and out of the turn list,
// as a follower's copies are (AreaUnits) - until they're near a player again or the level rises. Whoever runs the
// place (AreaOwnership: the owner, or whoever's alone there - a game of one too) runs it by the rule; a follower's
// copies are the roster's word already, nothing to throttle there. Folk in a fight - hostile to the players, or in
// one of the fight's own states ("attack", "npc combat": guards on raiders) - keeps its turns whatever the level
// leaves of the budget. Folk out of sight - on another floor of a building, flattened and hidden by
// scr_invis_enable_npc - keeps its turns too, and off the budget: that turn is the one that counts its transfer
// delay down and brings it back through a door, in or out, and a hidden folk does no work routine to speak of.
public sealed class NpcSimulation
{
    // (A look this often: who's nearest moves as folk and players walk, and the set follows - a step at a time.)
    private const int Every = 30;

    private readonly ModContext _context;
    private readonly AreaOwnership _ownership;
    private readonly Session _session;
    private readonly Func<bool> _inSharedWorld;
    private readonly Func<double> _level;
    private int _frame;
    // The folk stood down here (their AI off, out of the turns): what a rise of the level gives back, and what the
    // mod's unload does. Kept across a spell of following - the copies stay as they were then, the roster's word -
    // so coming back to the place knows which ones were ours to stand up again.
    private readonly HashSet<Instance> _stoodDown = new();
    // Whether an object is a settlement's folk (one of FolkObjects, or a child of one): read once each.
    private readonly Dictionary<int, bool> _folkOf = new();
    // The level last said (the log tells of a change, not of every look).
    private double _said = double.NaN;

    // The settlement's folk: the standing townsfolk (the peasants, smiths, traders and their kin - the miller's dog
    // with them), the patrollers and the roamers. The village's beasts are left out: chickens and cows wander at
    // their own small cost, and the caravan camp's coop keeps the village's chicken object (AreaUnits) - stood down,
    // a camp's chicken would stand out where the camp is everyone's own to run.
    private static readonly GameObjectId[] FolkObjects =
    {
        GameObjectId.o_village_standing, GameObjectId.o_village_patroller, GameObjectId.o_village_roaming,
    };

    public NpcSimulation(ModContext context, AreaOwnership ownership, Session session, Func<bool> inSharedWorld,
        Func<double> level)
    {
        _context = context;
        _ownership = ownership;
        _session = session;
        _inSharedWorld = inSharedWorld;
        _level = level;
        // (Before each save, everyone we stood down stands back up: no save should keep a town's folk asleep at
        // their AI - a load would find them standing still for good, nothing of ours left to wake them. The next
        // look stands the level's share down again.)
        SaveData.OnSaving(context, _ => StandUpAll());
    }

    // For the dev tools: the rule, and what's stood down here.
    public string DevSummary => $"level {Level():0.##}, {_stoodDown.Count} stood down";

    private double Level() => Math.Clamp(_level(), 0.1, 1.0);

    public void Tick()
    {
        if (++_frame % Every != 0)
            return;
        if (!Gm.InGame || Rooms.IsChanging)
        {
            // (A room's end takes its folk with it: the bookkeeping goes with them - no standing up of what's
            // already going or gone.)
            _stoodDown.Clear();
            return;
        }
        // (Following: the copies are the roster's word - nothing to throttle, nothing of ours to stand up.)
        if (!_inSharedWorld() || _ownership.Role == AreaRole.Follower)
            return;
        Look();
    }

    // The mod off (or reloaded) mid-game: whoever we stood down has their turns back - no one else would wake them.
    public void Clear()
    {
        StandUpAll();
        _folkOf.Clear();
        _said = double.NaN;
    }

    private void Look()
    {
        double level = Level();
        if (level >= 0.999)
        {
            // Everyone back at it - the level's word, said as it changes.
            int woke = StandUpAll().Count;
            if (level != _said)
            {
                _said = level;
                _context.Log($"NPC simulation x{level:0.##}: all of the settlement's folk simulated"
                    + (woke > 0 ? $" - {woke} stood back up" : ""));
            }
            return;
        }
        List<Cell> players = Here();
        if (players.Count == 0)
            return;
        List<Instance> folk = new();
        foreach (Instance unit in Instances.All(GameObjectId.o_enemy))
            if (IsFolk(unit.Get("object_index").AsInt))
                folk.Add(unit.Persist());
        if (folk.Count == 0)
        {
            // (No folk here - a dungeon's floor, the wilds: whatever we stood down went with the last room.)
            StandUpAll();
            return;
        }

        // The fight's own are never stood down - and count against the budget all the same: the share is of all
        // the folk here, so a fight costs it, and the peace around it is what the level trims. Out of sight
        // (Hidden) is never stood down either, but counts for nothing: at x 10000 it is the farthest from every
        // player there is, so the level stood it down first and kept it there - and with its turns gone its
        // transfer delay never counted down, so it could neither come in through a door nor go out one. The
        // share is of the folk in sight here, then.
        List<Instance> pinned = new(), eligible = new();
        int hidden = 0;
        foreach (Instance npc in folk)
        {
            if (Hidden(npc))
                hidden++;
            else
                (Fighting(npc) ? pinned : eligible).Add(npc);
        }
        int budget = Math.Max(0, (int)Math.Ceiling((folk.Count - hidden) * level) - pinned.Count);
        var stoodDown = new HashSet<Instance>();
        if (eligible.Count > budget)
            stoodDown.UnionWith(eligible
                .OrderBy(npc => NearestPlayer(npc, players))
                .ThenBy(npc => npc.Get("id").AsInt)
                .Skip(budget));

        // Stood down: their AI off - again each look, the game may wake one (a hit taken, a crime's panic) - and
        // out of the turn list, between turns only (a look never cuts a turn's walk short; one that can't land now
        // lands at the next, the AI off keeping the one waiting quiet meanwhile).
        foreach (Instance npc in stoodDown)
            if (npc.Get("ai_is_on") is { IsUndefined: false } on && on.AsBool)
                npc["ai_is_on"] = false;
        if (stoodDown.Count > 0)
            Units.RemoveFromTurns(stoodDown.Contains, betweenTurnsOnly: true);

        // Ours no longer: stood back up - their AI on, in the turns again (each once, whether the taking-out of
        // them landed or not: the game's own call doubles none).
        List<Instance> back = new();
        foreach (Instance was in _stoodDown)
            if (was.Exists && !stoodDown.Contains(was))
                back.Add(was);
        if (back.Count > 0)
            Units.ReturnToTurns(back);
        _stoodDown.Clear();
        _stoodDown.UnionWith(stoodDown);

        if (level != _said)
        {
            _said = level;
            _context.Log($"NPC simulation x{level:0.##}: {folk.Count - stoodDown.Count} of {folk.Count} of the settlement's folk active here.");
        }
    }

    // The folk we stood down here stood back up (their AI on, in the turns again); the bookkeeping emptied.
    private List<Instance> StandUpAll()
    {
        List<Instance> back = new();
        foreach (Instance npc in _stoodDown)
            if (npc.Exists)
                back.Add(npc);
        _stoodDown.Clear();
        if (back.Count > 0)
            Units.ReturnToTurns(back);
        return back;
    }

    // Our player and the other players in this place, by the cells their games say they're on - not their stand-ins:
    // one off our screen is culled and stops stepping, so its place here would be stale, and a client walking the
    // far side of town would count for nothing. The folk keep at it by how near they are to these.
    private List<Cell> Here()
    {
        var players = new List<Cell>();
        if (OurPlayer.State() is not { } ours)
            return players;
        players.Add(ours.Cell);
        foreach (RemotePlayer player in _session.Players)
            if (player.State is { } state && state.Place == ours.Place)
                players.Add(state.Cell);
        return players;
    }

    // The cells to the nearest player here (the greater of the two axes, as the game counts distance).
    private static int NearestPlayer(Instance npc, List<Cell> players)
    {
        Cell cell = Units.CellOf(npc);
        int nearest = int.MaxValue;
        foreach (Cell player in players)
            nearest = Math.Min(nearest, cell.DistanceTo(player));
        return nearest;
    }

    // Whether this one keeps its turns whatever the budget: hostile to the players, or in the fight's own states -
    // "attack" (on a player), "npc combat" (guards on raiders), "flee" (the panic's flight).
    private static bool Fighting(Instance npc)
    {
        if (npc.Get("is_player_enemy") is { IsUndefined: false } enemy && enemy.AsBool)
            return true;
        GmValue state = npc.Get("state");
        return !state.IsUndefined && state.AsString is "attack" or "npc combat" or "flee";
    }

    // Whether this one is out of sight - on another floor of a building (scr_invis_enable_npc flattens it, stands
    // it in "transition" and moves it to x 10000): its turn there is only the coming and going - the transfer
    // delay counted down, then scr_invis_disable_npc bringing it back through a door of its floor.
    private static bool Hidden(Instance npc)
    {
        if (npc.Get("image_yscale") is { IsUndefined: false } yscale && yscale.AsReal == 0)
            return true;
        GmValue state = npc.Get("state");
        return !state.IsUndefined && state.AsString == "transition";
    }

    // Whether an object is one of the settlement's folk (FolkObjects, or a child of one): read once each.
    private bool IsFolk(int obj)
    {
        if (!_folkOf.TryGetValue(obj, out bool folk))
        {
            folk = false;
            foreach (GameObjectId kind in FolkObjects)
                if (obj == (int)kind || Gm.ObjectIsAncestor(obj, (int)kind))
                {
                    folk = true;
                    break;
                }
            _folkOf[obj] = folk;
        }
        return folk;
    }
}
