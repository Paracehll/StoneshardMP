event_inherited();
id_name = "vineyard_thief";
town = "Mannshire";
name = ds_list_find_value(global.npc_constant_name, 146);
occupation = "worker";
scr_create_skill_map("Cut_Through");
scr_create_skill_map("Seize_the_Initiative");
scr_create_skill_map("Raise_Shield");
scr_create_skill_map("Ram");
time_period_morning = do_animation;
time_period_day = do_animation;
time_period_evening = do_animation;
time_period_night = do_animation;
__dsDebuggerListClear(myfloor_list);
ds_list_add(myfloor_list, "S1", "S1", "S1", "S1");
target_array = [1625, 1625, 1625, 1625];
target_array_switch = [1390, 1390, 1390, 1390];
idle_state = false;
ai_script = scr_enemy_choose_state_npc_prey;
can_trade_array = [0, 0, 0, 0];
chat = false;

if (room != r_mannshirevinery00floor && scr_quest_get_active("VineryThief"))
{
    dialog_id = "mannshire_vineyard_thief";
    ai_script = scr_enemy_choose_state;
    attack_tolerance = 0;
    morale_k = 0;
}
else if (scr_quest_get_complete("VineryThief"))
{
    dialog_id = "mannshire_vineyard_thief_returned";
}
else
{
    dialog_id = "npc_generic";
}

was_attacked_by_player = false;
cutscene_cough_sound = false;
time_to_live = -1;

postTakeDamage = function(arg0)
{
    if (!scr_quest_get_active("VineryThief") || room == r_mannshirevinery00floor || !ai_is_on)
        exit;
    
    if (is_player(arg0))
    {
        if (!is_player_enemy)
            scr_npc_transition_to_enemy(false);
        
        was_attacked_by_player = true;
    }
    else
    {
        was_attacked_by_player = false;
    }
    
    if (visible && is_player(arg0))
    {
        if (HP < (max_hp * 0.1) && dialog_id == "mannshire_vineyard_thief")
        {
            morale_value += 100;
            scr_npc_transition_to_neutral();
            dialog_id = "mannshire_vineyard_thief_wounded";
            scr_dialogue_start("mannshire_vineyard_thief_wounded");
            scr_npc_change_animation(13567, 1, image_xscale);
            scr_npc_lines_vineyard_update_thief_start_leave_timer();
            scr_setside(5376);
            ai_is_on = false;
            HP = 2;
            
            with (o_player)
            {
                if (scr_tile_distance_xy(x, y, other.x, other.y) <= 2)
                    scr_cast_knockback(id, other.id);
                
                scr_bleedChange(other.id, "tors", 10, 0, id);
                break;
            }
        }
    }
};
