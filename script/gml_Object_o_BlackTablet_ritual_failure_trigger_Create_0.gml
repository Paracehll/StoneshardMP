if (scr_quest_get_active("BlackTablet") && scr_npc_lines_black_tablet_is_ritual_failed())
{
    scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_FirstWave", true);
    scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_SecondWave", true);
    scr_quest_dismiss_incomplete("BlackTablet", "BlackTablet_ThirdWave", true);
    
    if (scr_quest_get_progress("BlackTablet", "BlackTablet_ReturnRelicPriest"))
    {
        if (scr_instance_exists_item(556))
            scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnLowcreyFinal", 0);
        else if (!instance_exists(o_npc_undertaker_RC))
            scr_npc_lines_black_tablet_pick_tablet_stage();
    }
    else if (scr_quest_get_progress("BlackTablet", "BlackTablet_ReturnRelicPriest") == 0)
    {
        scr_quest_set_progress("BlackTablet", "BlackTablet_ReturnRelicPriest", -2);
    }
    
    scr_dialogue_quest_update_journal("BlackTablet");
}

instance_destroy();
