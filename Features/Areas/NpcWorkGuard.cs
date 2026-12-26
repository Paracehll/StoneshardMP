using System;
using System.Collections.Generic;
using StoneForge;

// A town NPC's work (scr_npc_work): hooked to keep it from crashing the game.
[assembly: HookScript(nameof(Scripts.scr_npc_work))]

namespace StoneshardMP.Features.Areas;

// A town NPC's work routine (o_village_standing's do_peasant_work, from scr_npc_work) reads is_work when it has no
// working_array to work through - a flag only its room's creation code gives it, and only to those that need it. One
// without its room's setup has neither, and the game stopped: the host, at the mill, "Variable
// o_npc_miller_dog.is_work not set before reading it" (#41). The units we make get it (AreaUnits' RoomDefaults); any
// other without it gets the game's own default, false, before it works.
// Some work at a spot of their own: a smith at his anvil (o_npc_smith_mannshire's do_smith_work walks to work, or to
// temp_work when his son is at the anvil, and reads its x) - spots their room's creation code gives them. One without
// it (our copy of the owner's unit, or one the game made itself) had work as noone, and the game stopped: "Unable to
// find any instance for object index '-4'", a client entering Mannshire (#86).
// The script is more than that spot, though. Its switch over the time of day is what takes the NPC's poses at the
// spots of its schedule (a chair's sitting sprite, through do_peasant_work's working_array and do_animation's
// move_target) and puts it to bed for the night (do_sleep, onto target_array[3]) - and what wakes it come morning.
// Skipping the whole script for every NPC without a spot of its own kept the town standing: nobody sat at a chair,
// nobody slept in a bed. So the skip is only for one with no schedule (target_array) either - it stands where it is,
// and isn't put to bed, nothing would wake it - or whose spot is gone (an id of an instance that isn't here: the
// smith's anvil smashed). One its room gave a schedule but no spot keeps the script: its work is noone, and nothing
// in the switch reads it. The smiths' and carpenters' are excepted the other way round: their routines walk to
// whatever work holds unchecked, so one of them skips whenever its spot isn't here - schedule or none (#86).
public sealed class NpcWorkGuard
{
    private readonly ModContext _context;
    // (The objects already said to have no spot to work at, once each; those said to have no work flag, once
    // each - every spawn of the same object said it again, and a town's spawns were the log's bulk.)
    private readonly HashSet<int> _reported = new();
    private readonly HashSet<int> _noFlagSaid = new();
    // Where each NPC last stood by its work: its period and its target door. Said only when either changed.
    private readonly Dictionary<int, (int Period, long Target)> _last = new();
    // The NPCs whose work routine walks them onto their spot whatever work holds (target = work / temp_work), and
    // whether each object is one. Only these skip the script when their spot isn't here: the rest keep it, for the
    // time-of-day switch is what plays their poses and puts them to bed.
    private static readonly GameObjectId[] WalksToSpot =
    {
        GameObjectId.o_npc_smith_mannshire, GameObjectId.o_npc_smith_son_mannshire, GameObjectId.o_npc_smith_osbrook,
        GameObjectId.o_npc_carpenter_mannshire, GameObjectId.o_npc_carpenter_osbrook,
    };
    private readonly Dictionary<int, bool> _walksToSpot = new();

    public NpcWorkGuard(ModContext context)
    {
        _context = context;
        Scripts.scr_npc_work.Before(context, call =>
        {
            Instance npc = call.Self;
            if (!npc.Exists)
                return false;
            if (npc.Get("is_work").IsUndefined)
            {
                npc["is_work"] = false;
                if (_noFlagSaid.Add(npc.Get("object_index").AsInt))
                    context.Log($"{Gm.ObjectGetName(npc.Get("object_index").AsInt)} had no work flag: given the game's default");
            }
            GmValue work = npc.Get("work");
            if (work.IsUndefined)
                return false;
            if (!Here(work))
            {
                // No spot of its own here: work as noone (its room never gave it one), or a spot that isn't in this
                // room. The switch at the script's end still runs the NPC's time-of-day life - the poses at its
                // schedule's spots, the night's sleep - and none of that reads the spot. So one its room gave a
                // schedule (target_array) keeps the script when its work is noone: it sits at its chair and sleeps
                // in its bed as the game intends.
                //
                // One with neither - a copy of ours, or one the game made itself - runs its object's own routine in
                // that switch, and a smith's or carpenter's walks to the spot it hasn't got and reads it: "Unable to
                // find any instance for object index '-4'" (#86). It skips the script - stands where it is - and
                // isn't put to bed either: asleep with no schedule, nothing would wake it. A spot that's gone (an id
                // of an instance that isn't here any more) skips the same way: the smith reads it just the same.
                // The keep is only for those that don't walk to their spot: a smith's or carpenter's reads work
                // whatever it holds, so one of them skips whenever the spot isn't here, schedule or none (#86).
                using (GmArray? schedule = npc.Get("target_array").AsArray)
                    if (schedule is { Length: > 0 } && work.Kind == GmKind.Real && work.AsReal == -4
                        && !WalksToItsSpot(npc.Get("object_index").AsInt))
                        return false;
                if (_reported.Add(npc.Get("object_index").AsInt))
                    context.Log($"{Gm.ObjectGetName(npc.Get("object_index").AsInt)} has no spot to work at here: it stands instead");
                return true;
            }
            if (npc.Get("temp_work") is { IsUndefined: false } spare && !Here(spare))
                npc["temp_work"] = work;
            return false;
        });
        Scripts.scr_npc_work.After(context, call =>
        {
            Instance npc = call.Self;
            if (!npc.Exists)
                return;
            int id = npc.Get("id").AsInt;
            if (_last.Count > 4000)
                _last.Clear();
            int period = npc.Get("time_period").AsInt;
            Instance target = Instance.Of(npc.Get("target"));
            long targetId = target.IsNone || !target.Exists ? -1 : target.Get("id").AsInt;
            if (_last.TryGetValue(id, out var was))
            {
                if (was.Period != period)
                    _context.Log($"{Gm.ObjectGetName(npc.Get("object_index").AsInt)} works period {was.Period} -> {period}");
                else if (was.Target != targetId)
                    _context.Log($"{Gm.ObjectGetName(npc.Get("object_index").AsInt)} re-targets: door {was.Target} -> {targetId} (period {period})");
            }
            _last[id] = (period, targetId);
        });
    }

    // Whether this object is one whose work routine walks it onto its spot whatever work holds (the smiths', the
    // carpenters'): an object itself, or one of its kinds (Gm.ObjectIsAncestor). Worked out once per object.
    private bool WalksToItsSpot(int obj)
    {
        if (!_walksToSpot.TryGetValue(obj, out bool walks))
            _walksToSpot[obj] = walks = Array.Exists(WalksToSpot, o => obj == (int)o || Gm.ObjectIsAncestor(obj, (int)o));
        return walks;
    }

    // Whether a spot an NPC was given is in the room (an instance, or an object with one: the game reads its first).
    private static bool Here(GmValue spot)
        => spot.Kind != GmKind.String && Game.CallBuiltin("instance_exists", spot).AsBool;
}
