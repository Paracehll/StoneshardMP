if (sprite_index == s_RC_Undertaker_jailed_untie || sprite_index == s_RC_Undertaker_drink)
{
    state = "idle";
    scr_update_FSM_NPC();
    scr_cutscene_stop();
    
    if (scr_dialogue_complete("__blacktablet_priestattacked_flag"))
    {
        scr_camera_reset();
        ai_is_on = true;
        is_ignored_by_enemies = false;
        scr_npc_transition_to_enemy(true);
        scr_stateAttackAbs(true);
        scr_quest_set_progress("BlackTablet", "BlackTablet_Free", 1);
        scr_quest_set_progress("BlackTablet", "BlackTablet_ReadNote", 0);
    }
    
    scr_setside(5376);
}
else
{
    event_inherited();
}
