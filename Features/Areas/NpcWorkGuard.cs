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
// find any instance for object index '-4'", a client entering Mannshire (#86). Such an NPC skips its work routine - it
// stands where it is - and one whose temp_work is gone works at work instead.
// Only those walk to their spot: the smiths' do_smith_work and the carpenters' do_carpenter_work (target = work). Every
// other town NPC's routine checks its spot is there first, and most have none - o_village_standing's work = noone - so
// skipping theirs left them all in their plain standing sprite, never playing the pose a target gives them: Verren at
// Gwynnel's door never took his waiting pose, which the dialogue that opens it looks for, and the main quest stopped
// there (#103, #104).
public sealed class NpcWorkGuard
{
    // (The objects already said to have no spot to work at, once each.)
    private readonly HashSet<int> _reported = new();

    // The NPCs whose work routine walks them onto their spot (target = work / temp_work), and whether each object is one.
    private static readonly GameObjectId[] WalksToSpot =
    {
        GameObjectId.o_npc_smith_mannshire, GameObjectId.o_npc_smith_son_mannshire, GameObjectId.o_npc_smith_osbrook,
        GameObjectId.o_npc_carpenter_mannshire, GameObjectId.o_npc_carpenter_osbrook,
    };
    private readonly Dictionary<int, bool> _walksToSpot = new();

    public NpcWorkGuard(ModContext context)
    {
        Scripts.scr_npc_work.Before(context, call =>
        {
            Instance npc = call.Self;
            if (!npc.Exists)
                return false;
            if (npc.Get("is_work").IsUndefined)
            {
                npc["is_work"] = false;
                context.Log($"{Gm.ObjectGetName(npc.Get("object_index").AsInt)} had no work flag: given the game's default");
            }
            GmValue work = npc.Get("work");
            if (work.IsUndefined || !WalksToItsSpot(npc.Get("object_index").AsInt))
                return false;
            if (!Here(work))
            {
                if (_reported.Add(npc.Get("object_index").AsInt))
                    context.Log($"{Gm.ObjectGetName(npc.Get("object_index").AsInt)} has no spot to work at here: it stands instead");
                return true;
            }
            if (npc.Get("temp_work") is { IsUndefined: false } spare && !Here(spare))
                npc["temp_work"] = work;
            return false;
        });
    }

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
