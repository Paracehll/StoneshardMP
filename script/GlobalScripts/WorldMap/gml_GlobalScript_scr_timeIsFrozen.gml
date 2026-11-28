function scr_timeIsFrozen()
{
    if (scr_quest_get_active("BlackTablet"))
    {
        if (instance_exists(o_BlackTablet_ritual_controller))
        {
            with (o_BlackTablet_ritual_controller)
            {
                if (time_frozen_until == -1)
                {
                    if (scr_quest_get_progress("BlackTablet", "BlackTablet_PrepareRitual") >= 0)
                        return scr_npc_lines_black_tablet_is_ritual_stage();
                }
                else if (scr_timeGetTimestamp() >= time_frozen_until)
                {
                    return true;
                }
            }
        }
        else if (scr_globaltile_get("Location") == "RoadsideCemetery" && !(scr_npc_lines_black_tablet_is_ritual_complete() || scr_npc_lines_black_tablet_is_ritual_failed()) && scr_quest_get_progress("BlackTablet", "BlackTablet_PrepareRitual") >= 0)
        {
            return true;
        }
    }
    
    return false;
}
