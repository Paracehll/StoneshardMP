target_tag = "H1";

if (!scr_quest_get_progress("BlackTablet", "BlackTablet_Kill"))
{
    npc_sprite = 5806;
}
else
{
    var _progress = scr_quest_get_progress("BlackTablet", "BlackTablet_Free");
    
    if (scr_dialogue_complete("blackTabletIntroPriest03") && (!scr_quest_get_complete("BlackTablet") || scr_quest_get_progress("BlackTablet", "BlackTablet_CompleteRitual")))
        npc_sprite = 16400;
    else
        npc_sprite = 14792;
}

idle_state = false;
