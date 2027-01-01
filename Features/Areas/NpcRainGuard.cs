using System;
using StoneForge;

[assembly: HookScript(nameof(Scripts.scr_isNearTree))]

namespace StoneshardMP.Features.Areas;

// Rain checks for shelter once per unit, even those outside the turn list. Shelter
// skips both making o_db_wet and extending an existing effect via changeDuration.
// Scope it to that event: wading, dousing and the effect's own decay are separate.
internal sealed class NpcRainGuard
{
    private bool _inRain;
    private bool _anyFire;

    internal NpcRainGuard(ModContext context, Func<bool> enabled, Func<int, bool> isFolk)
    {
        // Rain runs on each screen, including a follower's copies. Read the live
        // combat state here: the rain event precedes Turns.OnTurn, even at 100%.
        context.OnCode("gml_Object_o_rain_Other_25", before: (_, _) =>
        {
            _inRain = enabled();
            _anyFire = _inRain && Gm.InstanceExists(GameObjectId.o_db_fire);
            return false;
        }, after: (_, _) => _inRain = false);

        Scripts.scr_isNearTree.Before(context, call =>
        {
            Instance npc = call.Self;
            if (!_inRain || npc.IsNone || !isFolk(npc.Get("object_index").AsInt))
                return false;
            string state = npc.Get("state").AsString;
            if (NpcSimulationPolicy.Fighting(state, npc.Get("is_player_enemy").AsBool)
                || state == "threat" || npc.Get("in_battle").AsBool)
                return false;

            // The same shelter check gates rain shortening a burn. Leave real
            // cover and the original fire branch intact for a burning villager.
            if (_anyFire && !Instance.Of(Game.CallScript("scr_instance_exists_in_list", npc,
                    (int)GameObjectId.o_db_fire)).IsNone)
                return false;
            call.Result = true;
            return true;
        });
    }
}
