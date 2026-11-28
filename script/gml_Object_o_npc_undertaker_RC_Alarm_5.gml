event_inherited();

if (scr_dialogue_complete("__blacktablet_captivedead_flag") && scr_quest_get_progress("BlackTablet", "BlackTablet_Kill") != 0)
{
    instance_destroy_enemy_not_execute();
    exit;
}

if (scr_npc_lines_black_tablet_is_ritual_stage())
{
    if (room == r_RoadsideCemetery_Chapel && scr_quest_get_started("BlackTablet") && scr_quest_get_progress("BlackTablet", "BlackTablet_Free"))
    {
        instance_destroy_enemy_not_execute();
        exit;
    }
    
    scr_npc_set_target(1014);
    
    if (instance_exists(move_target) && scr_quest_get_progress("BlackTablet", "BlackTablet_PrepareRitual") <= 0)
    {
        if (state == "transition")
            scr_invis_disable_npc(true, -4, move_target);
    }
}

if (!scr_quest_get_started("BlackTablet"))
{
    instance_destroy_enemy_not_execute();
    exit;
}
else
{
    __update_ritual_target_sprite();
    
    if (!scr_quest_get_progress("BlackTablet", "BlackTablet_Free"))
    {
        if (room == r_RoadsideCemetery_Chapel)
        {
            dialog_id = "crossroad_chapel_grimms_intro";
        }
        else
        {
            instance_destroy_enemy_not_execute();
            exit;
        }
    }
    else if (room == r_RoadsideCemetery_Chapel)
    {
        scr_invis_enable_npc();
    }
}

if (room == r_RoadsideCemetery_Chapel && !scr_quest_get_progress("BlackTablet", "BlackTablet_Free"))
{
    if (state != "KO")
        scr_npc_change_animation(14902);
    
    avatar = 11905;
}

__update_trades_availability();
