event_inherited();

if ((scr_dialogue_complete("__blacktablet_priestdead_flag") && scr_quest_get_progress("BlackTablet", "BlackTablet_Kill") != 0) || (room != r_RoadsideCemeteryMid && scr_npc_lines_black_tablet_is_ritual_stage()))
{
    instance_destroy_enemy_not_execute();
    exit;
}

if (scr_dialogue_complete("__blacktablet_priestgavecrossbow_flag"))
    scr_enemy_range_disable();

if (!scr_quest_get_complete("BlackTablet") && !scr_npc_lines_black_tablet_is_ritual_complete())
{
    can_trade_array = [0, 0, 0, 0];
    
    if (room == r_RoadsideCemeteryMid)
    {
        if (scr_quest_get_progress("BlackTablet", "BlackTablet_CompleteRitual") >= 0)
        {
            with (o_aeontabula_ritual)
                visible = true;
            
            ritual_tabula_visible = true;
            scr_npc_change_animation(14792);
            
            with (o_npc_target_black_tablet_ritual_priest)
                npc_sprite = other.sprite_index;
        }
    }
    
    if (scr_quest_get_progress("BlackTablet", "BlackTablet_Talk") >= 0)
    {
        dialog_id = "crossroad_chapel_priest";
    }
    else if (room == r_RoadsideCemeteryMid)
    {
        instance_destroy_enemy_not_execute();
        exit;
    }
    else if (room == r_RoadsideCemetery_Chapel)
    {
        if (scr_quest_get_progress("BlackTablet", "BlackTablet_Kill") && !scr_npc_lines_black_tablet_is_ritual_complete())
            scr_npc_lines_black_tablet_fight_over();
        
        if (scr_npc_get_global_info("is_praying"))
            scr_npc_lines_black_tablet_priest_start_praying();
    }
    
    if (scr_npc_get_global_info("ritual_active"))
    {
        scr_npc_change_animation(12965);
        
        with (o_npc_target_black_tablet_ritual_priest)
            npc_sprite = other.sprite_index;
        
        Knockback_Immunity = true;
        ai_is_on = false;
    }
    
    if (scr_npc_lines_black_tablet_is_ritual_stage())
    {
        scr_invis_disable_npc(true, -4, 8416);
        scr_npc_set_global_info("current_floor", "S1");
        state = "move_to_work";
    }
}

if (scr_dialogue_complete("blackTabletLost00") && !scr_dialogue_complete("blackTabletRitual01"))
    dialog_id = "crossroad_chapel_priest_failure";
