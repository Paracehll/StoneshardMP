event_inherited();
Miscast_Type = "Arcanistic_Miscast_Chance";

giant_skill_denied = function()
{
    if (instance_exists(target) && (target.size == "giant" || target.no_tp))
    {
        if (scr_can_interract_native(aoe_target, target, range))
        {
            scr_random_speech(target.no_tp ? "failCastStatic" : "failCastGiant", 100);
            
            with (target)
            {
                scr_guiAnimation(4728);
                scr_arcane_particles_spawn(4);
            }
            
            event_user(15);
        }
    }
};
