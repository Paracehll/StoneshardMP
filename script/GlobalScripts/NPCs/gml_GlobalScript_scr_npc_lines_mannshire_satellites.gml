function scr_npc_lines_mannshire_southerncamp_captain_check_equip(arg0, arg1)
{
    var _object = 4779;
    
    repeat (2)
    {
        if ((arg0 && _object == 4779) || (arg1 && _object == 4777))
        {
            with (_object)
            {
                if (instance_exists(children) && children.equipped)
                {
                    if (children.idName == "Hauberk Magistrate" || children.idName == "Heater Shield A")
                        return true;
                }
            }
        }
        
        _object = 4777;
    }
    
    return false;
}

function scr_npc_lines_mannshire_southerncamp_mage_check_equip()
{
    static __check_data = function(arg0)
    {
        if (__is_undefined(arg0))
            return false;
        
        var _tags = ds_map_find_value(arg0, "tags");
        
        if (is_string(_tags) && (_tags == "magic" || string_pos("magic", _tags) != 0))
            return true;
        
        return false;
    };
    
    with (o_weapon_slot_parent)
    {
        var _child = children;
        
        if (_child && instance_exists(_child))
        {
            if (_child.equipped && _child.type == "2hStaff")
            {
                if (__check_data(_child.data))
                    return true;
            }
        }
    }
    
    with (o_armor_slot_parent)
    {
        var _child = children;
        
        if (_child && instance_exists(_child) && _child.equipped)
        {
            var _type = _child.type;
            
            if (_type == "Chest" || _type == "Head")
            {
                if (__check_data(_child.data))
                    return true;
            }
        }
    }
    
    return false;
}

function scr_npc_lines_vineyard_quest_start()
{
    if (!scr_quest_get_started("VineryThief"))
    {
        scr_quest_start("VineryThief");
        scr_quest_set_progress("VineryThief", "VineryThief_Investigate", 0);
    }
    
    var _winery = scr_glmap_getLocation("Winery");
    var _winery_x = _winery.x;
    var _winery_y = _winery.y;
    var _camp = scr_glmap_getNearestLocationByCoord(_winery_x, _winery_y, "Camp", "Steppe", 1);
    assert(_camp, "Unable to locate any suitable POI");
    var _camp_x = _camp.x;
    var _camp_y = _camp.y;
    scr_globaltile_reset(_camp_x, _camp_y);
    scr_globaltile_location_replace("PointOfInterest", "Camp", "VineyardThiefCamp", "VineyardThiefCamp", _camp_x, _camp_y);
    scr_globaltile_set("Preset", room_get_name(r_prce_vineyardthiefcamp), _camp_x, _camp_y);
    scr_globaltile_set("fillSurfaceMobs", false, _camp_x, _camp_y);
}

function scr_npc_lines_vineyard_quest_reward_1()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        scr_inventory_add_item(4776, id, 250);
        scr_inventory_add_item(5213, id);
    }
    
    var _reputation = scr_globaltile_reputation_calc(100);
    var _mannshire = scr_glmap_getLocation("Mannshire");
    var _log = scr_settlementReputationLogCreate("quest", _reputation, "N/A", "VineryThief");
    var _x = _mannshire.x;
    var _y = _mannshire.y;
    scr_globaltile_reputation_update(_reputation, _x, _y);
    scr_globaltile_reputation_log(_log, _x, _y);
    scr_npc_lines_vineyard_thief_delete_wine();
}

function scr_npc_lines_vineyard_quest_reward_2()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        scr_inventory_add_item(4776, id, 350);
        
        repeat (2)
            scr_inventory_add_item(5213, id);
    }
    
    var _reputation = scr_globaltile_reputation_calc(200);
    var _mannshire = scr_glmap_getLocation("Mannshire");
    var _log = scr_settlementReputationLogCreate("quest", _reputation, "N/A", "VineryThief");
    var _x = _mannshire.x;
    var _y = _mannshire.y;
    scr_globaltile_reputation_update(_reputation, _x, _y);
    scr_globaltile_reputation_log(_log, _x, _y);
    scr_npc_lines_vineyard_thief_delete_wine();
}

function scr_npc_lines_vineyard_quest_reward_3()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        scr_inventory_add_item(4776, id, 400);
        
        repeat (3)
            scr_inventory_add_item(5213, id);
        
        repeat (4)
            scr_inventory_add_item(4964, id);
    }
    
    var _reputation = scr_globaltile_reputation_calc(250);
    var _mannshire = scr_glmap_getLocation("Mannshire");
    var _log = scr_settlementReputationLogCreate("quest", _reputation, "N/A", "VineryThief");
    var _x = _mannshire.x;
    var _y = _mannshire.y;
    scr_globaltile_reputation_update(_reputation, _x, _y);
    scr_globaltile_reputation_log(_log, _x, _y);
    scr_npc_lines_vineyard_thief_delete_wine();
}

function scr_npc_lines_vineyard_thief_healing_cutscene_common(arg0)
{
    if (!instance_exists(o_npc_vineyard_thief))
    {
        scr_cutscene_stop();
        exit;
    }
    
    with (o_npc_vineyard_thief)
    {
        var _player = instance_nearest(x, y, o_player);
        
        if (!instance_exists(_player))
            continue;
        
        scr_dialogue_cutscene_clear_player_effects();
        
        if (scr_tile_distance_xy(x, y, _player.x, _player.y) <= 1)
        {
            scr_npc_change_animation(arg0, 1, image_xscale);
            
            if (arg0 == 13626)
            {
                with (_player)
                    scr_guiAnimation(89);
                
                scr_dialogue_cutscene_skill_cooldown(6378);
                scr_audio_play_at(2446);
            }
            else
            {
                with (_player)
                {
                    var _px = x;
                    var _py = y - 26 - 13;
                    
                    with (instance_create_depth(_px, _py, 0, o_gui_animation))
                        charges = 1;
                }
                
                scr_audio_play_at(966);
            }
            
            scr_states_off(false);
        }
        else
        {
            scr_player_cutscene_walk(id, false, method(
            {
                sprite: arg0
            }, function()
            {
                scr_npc_lines_vineyard_thief_healing_cutscene_common(sprite);
            }));
        }
        
        break;
    }
}

function scr_npc_lines_vineyard_thief_cauterize()
{
    scr_npc_lines_vineyard_thief_healing_cutscene_common(13626);
}

function scr_npc_lines_vineyard_thief_bandageheal()
{
    scr_npc_lines_vineyard_thief_healing_cutscene_common(15328);
}

function scr_npc_lines_vineyard_thief_check_cauterize()
{
    with (o_skill_cauterize_wounds_ico)
    {
        if (is_open)
            return true;
    }
    
    return false;
}

function scr_npc_lines_vineyard_thief_fight()
{
    with (o_dialogue)
    {
        with (owner)
        {
            scr_npc_transition_to_enemy();
            scr_stateAttackAbs(true);
        }
    }
}

function scr_npc_lines_vineyard_refuse_mercy()
{
    with (o_npc_vineyard_thief)
        time_to_live = 10;
}

function scr_npc_lines_vineyard_thief_check_wine()
{
    if (variable_global_exists("__smh_scr_npc_lines_vineyard_thief_check_wine"))
    {
        if (global.__smh_scr_npc_lines_vineyard_thief_check_wine)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_npc_lines_vineyard_thief_check_wine", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    with (o_inv_comm_wine)
    {
        if (is_numeric(data) && ds_map_find_value(data, "vineryThiefIndicator"))
            return true;
    }
    
    return false;
}

function scr_npc_lines_vineyard_thief_delete_wine()
{
    with (o_inv_comm_wine)
    {
        if (is_numeric(data) && ds_map_find_value(data, "vineryThiefIndicator"))
        {
            scr_item_destroy(id, false);
            return true;
        }
    }
    
    return false;
}

function scr_npc_lines_vineyard_thief_reveal_location()
{
    scr_quest_set_progress("VineryThief", "VineryThief_Investigate", 1);
    scr_quest_set_progress("VineryThief", "VineryThief_FindThief", 0);
    var _camp = scr_glmap_getLocation("VineyardThiefCamp");
    
    if (_camp)
    {
        var _camp_x = _camp.x;
        var _camp_y = _camp.y;
        scr_globalmapRumorSet(_camp_x, _camp_y, "Camp", "N/A", "N/A", "Camp");
        scr_dialogue_reveal_papermap_area(_camp_x, _camp_y, 0, 0, false);
    }
}

function scr_npc_lines_vineyard_quest_failed()
{
    var _reputation = scr_globaltile_reputation_calc(-200);
    var _mannshire = scr_glmap_getLocation("Mannshire");
    var _log = scr_settlementReputationLogCreate("questFail", _reputation, "N/A", "VineryThief");
    var _x = _mannshire.x;
    var _y = _mannshire.y;
    scr_globaltile_reputation_update(_reputation, _x, _y);
    scr_globaltile_reputation_log(_log, _x, _y);
    var _winery = scr_glmap_getLocation("Winery");
    var _winery_x = _winery.x;
    var _winery_y = _winery.y;
    var _data = scr_npc_get_global_data("mann_vineyardowner", _x, _y);
    
    if (!__is_undefined(_data) && _data != -4)
        ds_map_set(_data, "bonus_selling_price", ds_map_find_value(_data, "bonus_selling_price") + 0.15);
    else
        print_w("NPC global data is undefined");
}

function scr_npc_lines_vineyard_check_thief_agro()
{
    if (scr_dialogue_complete("vineryThiefConfront03A") || scr_dialogue_complete("vineryThiefConfront05A") || scr_dialogue_complete("vineryThiefFight"))
        return true;
    
    return false;
}

function scr_npc_lines_vineyard_update_thief_target()
{
    with (o_npc_vineyard_thief)
    {
        if (!ai_is_on)
        {
            ai_is_on = true;
            state = "idle";
            scr_update_FSM_NPC();
            state = "move_to_work";
            target_array = target_array_switch;
            ai_script = scr_enemy_choose_state_npc_prey;
        }
        
        if (scr_dialogue_complete("vineryThiefFight02"))
        {
            with (o_npc_target_vine_thief_camp_2)
            {
                npc_sprite = 16078;
                set_image_xscale = -1;
            }
        }
        
        if (scr_dialogue_complete("vineryThiefConfront08A") || scr_dialogue_complete("vineryThiefConfront08B"))
            target_array = target_array_switch;
    }
}

function scr_npc_lines_vineyard_update_thief_start_leave_timer()
{
    with (o_npc_vineyard_thief)
    {
        var _ts = scr_npc_get_global_info("leave_start_timestamp");
        
        if (!_ts)
            scr_npc_set_global_info("leave_start_timestamp", scr_timeGetTimestamp());
    }
}

function scr_npc_lines_vineyard_update_thief_check_leave_timer()
{
    with (o_npc_vineyard_thief)
    {
        if (scr_quest_get_complete("VineryThief"))
            return true;
        
        var _ts = scr_npc_get_global_info("leave_start_timestamp");
        
        if (_ts && scr_timeGetPassed(_ts, 2) >= 1)
            return true;
    }
    
    return false;
}

function scr_npc_lines_vineyard_check_bed_unlocked()
{
    return scr_dialogue_complete("vineryAdminReward");
}
