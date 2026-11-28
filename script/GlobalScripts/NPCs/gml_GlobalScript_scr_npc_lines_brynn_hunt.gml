function scr_npc_lines_brynn_hunt_is_quest_available()
{
    return scr_atr("LVL") >= 8 || scr_quest_get_started("BrynnBoarHunt");
}

function scr_npc_lines_brynn_hunt_door_check()
{
    if (scr_npc_lines_brynn_hunt_is_quest_available())
    {
        with (o_loot_note_toolshop)
        {
            if (scr_dialogue_complete("__brynnBoarHunt_flag_failed"))
                instance_create_depth(x, y, depth, o_loot_order_toolshop);
            
            instance_destroy();
        }
    }
    
    if ((scr_quest_get_complete("BrynnBoarHunt") && !scr_dialogue_complete("__brynnBoarHunt_flag_failed")) || scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_KillGhoul"))
    {
        always_open = true;
        is_crime_door = false;
        is_lock = false;
    }
    else
    {
        always_open = false;
        is_crime_door = true;
        is_lock = true;
    }
}

function scr_npc_lines_brynn_hunt_trapdoor_check()
{
    with (o_Door_ToolshopCellar)
    {
        is_lock = true;
        
        if (!scr_quest_get_active("BrynnBoarHunt"))
        {
            image_yscale = 0;
            break;
        }
        
        if (scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_Descend") != 0)
        {
            image_yscale = 0;
            break;
        }
        
        if (scr_quest_get_active("BrynnBoarHunt") && scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_Descend") >= 0)
            is_lock = false;
        
        image_yscale = scr_dialogue_complete("brynnHuntIntroAccept01") ? 1 : 0;
    }
}

function scr_npc_lines_brynn_hunt_start_quest()
{
    scr_quest_start("BrynnBoarHunt");
    scr_quest_set_progress("BrynnBoarHunt", "BrynnBoarHunt_Descend", 0);
}

function scr_npc_lines_brynn_hunt_start_countdown()
{
    scr_quest_set_timestamp("BrynnBoarHunt", scr_timeGetTimestamp());
}

function scr_npc_lines_brynn_hunt_countdown_check()
{
    var _roomName = scr_globaltile_get("room_type");
    var _ts = scr_quest_get_timestamp("BrynnBoarHunt");
    
    if (!_ts || scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_Descend"))
        exit;
    
    if (_roomName != room_get_name(r_Brynn_SE))
    {
        if (scr_timeGetPassed(_ts, 3) >= 2)
            scr_npc_lines_brynn_hunt_fail_quest();
    }
    else
    {
        scr_quest_set_timestamp("BrynnBoarHunt", _ts + 1);
    }
}

function scr_npc_lines_brynn_hunt_variables()
{
    var _reward = 300;
    scr_dialogue_variable_set("reward", _reward);
    scr_dialogue_set_text_variable(["brynnHuntIntroReward00", "brynnHuntOutro03", "brynnHuntOutro04b"], "reward", _reward);
}

function scr_npc_lines_brynn_hunt_reward()
{
    scr_npc_lines_brynn_hunt_variables();
    var _reward = scr_dialogue_variable_get("reward");
    var _count = scr_dialogue_complete("brynnHuntOutro03b_pc") ? 2 : 1;
    scr_reward_ext(_reward * _count, false);
    scr_quest_set_progress("BrynnBoarHunt", "BrynnBoarHunt_Reward", 1);
    scr_quest_set_complete("BrynnBoarHunt");
}

function scr_npc_lines_brynn_hunt_bonus_reward()
{
    if (!instance_exists(o_dialogue))
        exit;
    
    with (o_npc_giselbert_brynn)
    {
        var _data = scr_npc_get_global_data();
        
        if (__is_undefined(_data) || _data == -4)
        {
            print_w("NPC global data is undefined");
            break;
        }
        
        ds_map_set(_data, "last_player_visit_timestamp", scr_timeGetTimestamp());
        ds_map_set(_data, "bonus_selling_price", ds_map_find_value(_data, "bonus_selling_price") - 0.1);
    }
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(5232);
}

function scr_npc_lines_brynn_hunt_fail_quest()
{
    scr_quest_set_timestamp("BrynnBoarHunt", -1);
    scr_dialogue_complete("__brynnBoarHunt_flag_failed", true);
    scr_quest_discard("BrynnBoarHunt", true);
}

function scr_npc_lines_brynn_hunt_cutscene_update_cellar_target()
{
    target_array = [154201, 154201, 154201, 154201];
}

function scr_npc_lines_brynn_hunt_cutscene_walk_to_cellar()
{
    with (o_npc_giselbert_brynn)
    {
        scr_npc_lines_brynn_hunt_cutscene_update_cellar_target();
        scr_npc_walk_to_target(target_array[0], true);
    }
}

function scr_npc_lines_brynn_hunt_cutscene_open_cellar()
{
    with (o_npc_giselbert_brynn)
    {
        with (o_ToolshopCellarDoor)
        {
            image_yscale = 1;
            image_index = 0;
            image_speed = 1;
            scr_audio_play_at(123);
            audio_stop_sound(snd_amb_ghoulquest_cellar_closed);
            scr_audio_play_at_loop(618, 78);
        }
        
        scr_npc_change_animation(1318);
    }
}
