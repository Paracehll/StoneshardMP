function scr_quest_check_bedroll_placement_blockers()
{
    if (scr_quest_get_active("BlackTablet"))
    {
        if (scr_npc_lines_black_tablet_is_ritual_stage() && room == r_RoadsideCemeteryMid)
            return true;
    }
    
    return false;
}
