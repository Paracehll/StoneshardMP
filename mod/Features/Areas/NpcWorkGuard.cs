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
// The routine also tells an NPC where to stand by the time of day (its door for the period): when one keeps walking
// to a building over and over, its word here says when it re-targets, and for which period.
public sealed class NpcWorkGuard
{
    private readonly ModContext _context;
    // Where each NPC last stood by its work: its period and its target door. Said only when either changed.
    private readonly Dictionary<int, (int Period, long Target)> _last = new();

    public NpcWorkGuard(ModContext context)
    {
        _context = context;
        Scripts.scr_npc_work.Before(context, call =>
        {
            Instance npc = call.Self;
            if (npc.Exists && npc.Get("is_work").IsUndefined)
            {
                npc["is_work"] = false;
                context.Log($"{Gm.ObjectGetName(npc.Get("object_index").AsInt)} had no work flag: given the game's default");
            }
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
}
