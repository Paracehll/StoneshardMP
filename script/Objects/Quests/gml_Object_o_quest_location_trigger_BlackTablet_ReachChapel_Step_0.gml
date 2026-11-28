if (place_meeting(x, y, o_player))
{
    if (room == r_RoadsideCemeteryMid_Desecrated)
    {
        instance_create_depth(0, 0, 0, o_BlackTablet_ritual_failure_trigger);
    }
    else
    {
        scr_quest_set_progress("BlackTablet", "BlackTablet_ReachChapel", 1);
        scr_quest_set_progress("BlackTablet", "BlackTablet_Explore", 0);
    }
    
    instance_destroy();
}
