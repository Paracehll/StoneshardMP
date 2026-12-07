using System;
using System.Collections.Generic;
using System.Linq;
using StoneForge;

// A town NPC shown again (scr_invis_disable_npc): hooked to keep it from crashing the game.
[assembly: HookScript(nameof(Scripts.scr_invis_disable_npc))]

namespace StoneshardMP.Features.Areas;

// A town NPC out of sight - on another floor of an inn, gone through a door - comes back through one of its doors (its
// target_array, o_NPC_target ids its room's creation code gives it), unless it has none, when it's back where it started
// (xstart / ystart). The game's scr_invis_disable_npc stops ("I64 argument is unset", in scr_pat_prototype) when the door
// it settles on isn't in the room: one it was given, or - picking one itself - the door for the time of day, when no
// open door of its is here to take instead (the host, a client entering the inn a second time; a client once the host
// had left the tavern, #40). Such an NPC has no doors for that call - it's back where it started instead.
//
// Its doors must be back the moment the call is done: a trader's stall (c_TraidingSpot) reads its target_array[1] every
// step, and with none, the game stops (#49, #55). So the guard makes that call itself - the doors set aside, the game's
// script run, the doors put back in a finally - rather than across a before and an after hook, which a failed call could
// leave unpaired (#55: an NPC left with no doors). And the stall skips a step it can't take instead of stopping the game.
public sealed class NpcDoorGuard
{
    private readonly ModContext _context;
    // The stalls already reported as skipping a step (once each).
    private readonly HashSet<int> _reportedStalls = new();
    // The town NPCs sent from their doors lately, and when the counting began: one sent back again and again is
    // walking to a door that never loads, and the word of its doors says why.
    private readonly Dictionary<int, (long At, int Count)> _bounces = new();
    private const int BounceLimit = 3;
    private const long BounceWindowMs = 20000;

    public NpcDoorGuard(ModContext context)
    {
        _context = context;
        Scripts.scr_invis_disable_npc.Before(context, call =>
        {
            Instance npc = call.Self;
            // (The bounce count: every door-driven send of one npc, the same one, within the window.)
            if (npc.Exists && (call.Args.Length <= 1 || call.Args[1].IsUndefined
                    || call.Args[1].Kind == GmKind.Real && call.Args[1].AsReal == -4))
                CountBounce(npc);
            // (Only when it's to come back through a door: no position given.)
            if (call.Args.Length > 1 && !(call.Args[1].Kind == GmKind.Real && call.Args[1].AsReal == -4))
                return false;
            GmArray? doors = npc.Get("target_array").AsArray;
            if (doors == null || doors.Length == 0)
                return false;                        // (no doors at all: the game's own word - back where it started)
            if (HasDoor(npc, doors, call.Args.Length > 2 ? call.Args[2] : GmValue.Undefined))
            {
                doors.Dispose();
                return false;                        // (a door of its is here: the game's own way)
            }
            // Its doors are named but none of them is loaded (the rooms they stand in aren't): the game's own word
            // for this is back where it started - and its work then walks it to the door again the moment it's
            // back, for ever. It stays where it stands instead, until a door of its is here to take it.
            string name = Gm.ObjectGetName(npc.Get("object_index").AsInt);
            context.Log($"{name} has no door of its {doors.Length} here (none of them loaded) - it stays where it is");
            doors.Dispose();
            return true;
        });

        // A stall whose trader has fewer than two doors - for any reason - skips its step rather than stop the game.
        context.OnCode("gml_Object_c_TraidingSpot_Step_0", before: (stall, _) => !TraderHasDoors(stall));
    }

    // The same npc sent from its door again and again: said once each window, with the word of its doors - which of
    // them exist, and the floors they name - so the bounce tells what it's bouncing on.
    private void CountBounce(Instance npc)
    {
        int id = npc.Get("id").AsInt;
        long now = Environment.TickCount64;
        if (!_bounces.TryGetValue(id, out var seen) || now - seen.At > BounceWindowMs)
            seen = (now, 0);
        seen.Count++;
        _bounces[id] = seen;
        if (seen.Count < BounceLimit)
            return;
        _bounces.Remove(id);
        using GmArray? doors = npc.Get("target_array").AsArray;
        string word = doors == null || doors.Length == 0 ? "none named"
            : string.Join(", ", doors.Select(d => Instance.Of(d) is { IsNone: false } door && door.Exists
                ? $"a door to {door.Get("target_tag").AsString} (here)"
                : "a door not loaded"));
        _context.Log($"{Gm.ObjectGetName(npc.Get("object_index").AsInt)} was sent from its door {seen.Count} time(s) in {BounceWindowMs / 1000} s - it keeps coming back (its doors: {word})");
    }

    // Whether the stall's trader (myNpc) is gone or has the second door its step reads (target_array[1]). Rooms give a
    // stall its trader as an object (myNpc = 578), not an instance - the step reads its first instance's doors - so it's
    // found as Handles.Owner does: read as an instance id, it was never there, and the stall still stopped the game (#69).
    private bool TraderHasDoors(Instance stall)
    {
        Instance npc = Combat.Handles.Owner(stall.Get("myNpc"));
        if (npc.IsNone || !npc.Exists)
            return true;
        using GmArray? doors = npc.Get("target_array").AsArray;
        if (doors != null && doors.Length > 1)
            return true;
        if (_reportedStalls.Add(stall.Get("id").AsInt))
            _context.Log($"{Gm.ObjectGetName(npc.Get("object_index").AsInt)}'s stall skipped: it has {doors?.Length ?? 0} door(s), the stall reads its second");
        return false;
    }

    // Whether scr_invis_disable_npc will end on a door that's here: the one it was given; or, picking one itself, the door
    // for the time before now (time_period - 1) if it's here, else any open one of its (image_index 1) it takes instead.
    private static bool HasDoor(Instance npc, GmArray doors, GmValue given)
    {
        if (Instance.Of(given) is { IsNone: false } door)
            return door.Exists;
        int time = npc.Get("time_period").AsInt - 1;
        if (time < 0)
            time = 3;
        if (time < doors.Length && Instance.Of(doors[time]).Exists)
            return true;
        return doors.Any(d => Instance.Of(d) is { IsNone: false } here && here.Exists && here.Get("image_index").AsReal == 1);
    }
}
