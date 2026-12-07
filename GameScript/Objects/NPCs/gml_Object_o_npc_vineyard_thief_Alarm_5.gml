event_inherited();

if (scr_dialogue_complete("__vineryThief_flag_killed"))
{
    instance_destroy_enemy_not_execute();
    exit;
}

if (room == r_mannshirevinery00floor)
{
    if (!scr_dialogue_complete("vineryThiefConfront08A") && !scr_dialogue_complete("vineryThiefFight03A_pc"))
    {
        if (scr_dialogue_complete("vineryThiefFight04") || scr_dialogue_complete("vineryThiefConfront08B") || !scr_quest_get_complete("VineryThief"))
            instance_destroy_enemy_not_execute();
    }
}
else
{
    if (!scr_quest_get_active("VineryThief") || scr_npc_lines_vineyard_update_thief_check_leave_timer())
    {
        instance_destroy_enemy_not_execute();
        exit;
    }
    
    if (scr_dialogue_complete("vineryThiefFight02"))
    {
        with (o_npc_target_vine_thief_camp_2)
        {
            npc_sprite = 16078;
            set_image_xscale = -1;
        }
        
        target_array = target_array_switch;
        
        if (instance_exists(target_array[0]))
            scr_invisible_teleport(target_array[0].x + 13, target_array[0].y + 13);
        
        scr_npc_change_animation(16078, 1, -1);
    }
    
    scr_npc_lines_vineyard_update_thief_target();
    
    if (scr_dialogue_complete("vineryThiefFight00"))
    {
        dialog_id = "mannshire_vineyard_thief_wounded";
        ai_is_on = false;
    }
    else if (!scr_npc_lines_vineyard_check_thief_agro() && scr_dialogue_complete("vineryThiefConfront00"))
    {
        dialog_id = "thief_camp_greetings";
    }
}
