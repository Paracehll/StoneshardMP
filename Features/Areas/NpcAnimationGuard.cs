using StoneForge;

namespace StoneshardMP.Features.Areas;

// Mannshire's guard sergeant ends an animation by reading the work target's sound list. A multiplayer copy of the
// sergeant can wear the animation its area owner has without having the room-created work target of its own: its
// move_target is still the game's -4 ("no instance"). The sergeant's Animation End event reads that target without
// asking whether it is there - unlike the base town NPC event, which does - so the animation ending stopped the game
// with "Unable to find instance for object index -4".
//
// Only that one event is changed. Its inherited event has nothing to do without a work target for this sergeant (the
// base event checks the target before using it, and its single-animation and speech settings keep their defaults),
// while the sergeant's own code reads the target directly. A valid target still runs the game's event unchanged.
public sealed class NpcAnimationGuard
{
    public NpcAnimationGuard(ModContext context)
    {
        context.OnCode("gml_Object_o_npc_guard_sergeant_mannshire_Other_7", before: (guard, _) =>
        {
            if (guard.IsNone || !guard.Exists)
                return false;
            GmValue target = guard.Get("move_target");
            if (target.Kind == GmKind.Real && Game.CallBuiltin("instance_exists", target).AsBool)
                return false;
            return true;
        });
    }
}
