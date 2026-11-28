function scr_dialogue_contract_start(arg0, arg1 = undefined)
{
    with (o_dialogue)
        scr_dialogue_set_first_talk(true);
    
    if (instance_exists(o_dialogue))
        scr_dialogue_change_context(arg0, arg1);
    else
        scr_dialogue_start_topic(arg0, arg1);
}

function scr_dialogue_contract_check_blocker_quests()
{
    if (scr_quest_get_active("GatheringCaravan") && !instance_is(owner, 4603))
    {
        if (scr_globaltile_get("Owner") == "Osbrook" && scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_Contracts") != 1)
            return true;
    }
    
    return false;
}

function scr_dialogue_contract_check_active()
{
    with (owner)
    {
        var _size = ds_list_size(contract_list);
        
        for (var i = 0; i < _size; i++)
        {
            var _contract_map = scr_contract_get_map(ds_list_find_value(contract_list, i));
            
            if (ds_map_find_value(_contract_map, "isTaken"))
            {
                with (o_dialogue)
                    scr_dialogue_contract_choose_prep(_contract_map);
                
                return true;
            }
        }
    }
    
    return false;
}

function scr_dialogue_contract_check_retroactive()
{
    if (scr_dialogue_contract_check_blocker_quests())
        return false;
    
    with (owner)
    {
        var _size = ds_list_size(contract_list);
        
        for (var i = 0; i < _size; i++)
        {
            var _contract_map = scr_contract_get_map(ds_list_find_value(contract_list, i));
            
            if (!ds_map_find_value(_contract_map, "isTaken") && ds_map_find_value(_contract_map, "isComplete"))
            {
                with (o_dialogue)
                    scr_dialogue_contract_choose_prep(_contract_map);
                
                return true;
            }
        }
    }
    
    return false;
}

function scr_dialogue_npc_get_contract_count()
{
    var _contract_list = owner.contract_list;
    var _count = ds_list_size(_contract_list);
    
    if (instance_is(owner, 4603) && scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_Contracts") != 1)
        _count = min(_count, 1);
    
    return _count;
}

function scr_dialogue_npc_has_contracts()
{
    var _contract_list = owner.contract_list;
    var _count = scr_dialogue_npc_get_contract_count();
    
    if (scr_dialogue_contract_check_blocker_quests())
        return false;
    
    if (_count > 0)
    {
        for (var i = 0; i < _count; i++)
        {
            var _contract_map = scr_contract_get_map(ds_list_find_value(_contract_list, i));
            
            if (!ds_map_find_value(_contract_map, "isComplete") && !ds_map_find_value(_contract_map, "isTaken"))
            {
                var _can_be_taken = ds_map_find_value(_contract_map, "canBeTaken");
                
                if (!__is_undefined(_can_be_taken) && !_can_be_taken)
                    return false;
            }
        }
        
        return true;
    }
    
    return false;
}

function scr_dialogue_contract_is_active_contract_complete()
{
    with (owner)
    {
        var _size = ds_list_size(contract_list);
        
        for (var i = 0; i < _size; i++)
        {
            var _contract_map = scr_contract_get_map(ds_list_find_value(contract_list, i));
            
            if (ds_map_find_value(_contract_map, "isComplete") && ds_map_find_value(_contract_map, "isTaken"))
            {
                other.contract_current = _contract_map;
                return true;
            }
        }
    }
    
    return false;
}

function scr_dialogue_contract_update_dungeon_mod_hover()
{
    scr_globaltile_dungeon_set("dungeon_modification_show", true, contract_dungeon_x, contract_dungeon_y);
}

function scr_dialogue_contract_prepare_text()
{
    if (live_call())
        return global.live_result;
    
    var _contract_list = owner.contract_list;
    var _size = scr_dialogue_npc_get_contract_count();
    var _contract_count_max = 3;
    contract_refs = {};
    scr_dialogue_set_alias("contractGet", "contractGet" + string(min(_size, _contract_count_max)));
    
    for (var i = 0; i < _contract_count_max; i++)
    {
        var _char = string(i + 1);
        var _variable_name = "contract_name" + _char;
        var _option_key = "contractGet" + _char + "_pc";
        scr_dialogue_complete(_option_key, false);
        
        if (i < _size)
        {
            var _contract_map = scr_contract_get_map(ds_list_find_value(_contract_list, i));
            var _contract_id = ds_map_find_value(_contract_map, "contract_id");
            var _contract_name = scr_contract_find_text(_contract_id, 1);
            scr_dialogue_set_text_variable(_option_key, _variable_name, _contract_name);
            
            if (_size > 1)
                scr_dialogue_set_text_variable("contractGet", _variable_name, _contract_name);
            else
                scr_dialogue_set_text_variable("contractGet", "contract_name", _contract_name);
            
            variable_struct_set(contract_refs, _option_key, _contract_map);
        }
        else
        {
            scr_dialogue_complete(_option_key, true);
        }
    }
}

function scr_dialogue_contract_prepare_terms_text()
{
    var _uncompletion_options = ["contractAdvance_pc", "contractReward_pc", "contractTime_pc", "dungeonInfo_pc", "bossInfo_pc", "contractAdvance_pc", "contractInfoReward_pc"];
    array_foreach(_uncompletion_options, function(arg0)
    {
        scr_dialogue_complete(arg0, false);
    });
}

function scr_dialogue_contract_prepare_terms_time_text()
{
    var _contract_map = contract_current;
    var _contract_deadline = ceil(ds_map_find_value(_contract_map, "Contract_Deadline") / 24);
    
    if (_contract_deadline > 1)
    {
        if (scr_caravanUpgradeIsOpen("Network"))
            _contract_deadline++;
    }
    
    var _term_string = scr_timeFormat(_contract_deadline, 3);
    scr_dialogue_set_text_variable(["contractAccept", "contractTime"], "term", _term_string);
}

function scr_dialogue_contract_choose(arg0)
{
    if (live_call(arg0))
        return global.live_result;
    
    var _contract_map = variable_struct_get(contract_refs, arg0);
    var _contract_id = ds_map_find_value(_contract_map, "contract_id");
    
    if (instance_exists(owner))
        ds_map_set(_contract_map, "Owner_Name", object_get_name(owner.object_index));
    
    if (ds_map_find_value(global.characterDataMap, "mannshire_contract_boost") && scr_globaltile_get("Owner") == "Mannshire")
    {
        var _keys = variable_struct_get_names(contract_refs);
        array_foreach(_keys, function(arg0)
        {
            var _contract_map = variable_struct_get(contract_refs, arg0);
            
            if (scr_contract_flag_check(_contract_map, UnknownEnum.Value_2))
            {
                scr_contract_flag_set(_contract_map, UnknownEnum.Value_2, false);
                ds_map_set(_contract_map, "Contract_Reward", ds_map_find_value(_contract_map, "Contract_Reward") / 2);
            }
        }, 0, array_length(_keys));
        
        if (!scr_contract_flag_check(_contract_map, UnknownEnum.Value_2))
        {
            scr_contract_flag_set(_contract_map, UnknownEnum.Value_2);
            ds_map_set(_contract_map, "Contract_Reward", ds_map_find_value(_contract_map, "Contract_Reward") * 2);
        }
    }
    
    scr_dialogue_contract_choose_prep(_contract_map);
}

function scr_dialogue_contract_choose_prep(arg0)
{
    if (live_call(arg0))
        return global.live_result;
    
    var _description = scr_contract_parse_desc_line(arg0);
    var _xy = ds_map_find_value(arg0, "Dungeon_Coordinate");
    var _x = real(string_extract(_xy, "/", 0));
    var _y = real(string_extract(_xy, "/", 1));
    contract_current = arg0;
    contract_dungeon_x = _x;
    contract_dungeon_y = _y;
    scr_dialogue_set_text_variable("contractDesc", "contract_desc", _description);
    scr_dialogue_set_text_variable(["dungeonInfoSmall", "dungeonInfoLarge"], "dungeon_name", scr_dialogue_contract_get_dungeon_name());
    scr_dialogue_set_text_variable(["bossInfoNecromancer", "dungeonModMiasmas", "dungeonModTrapgate", "dungeonModSpirits", "dungeonModWhispers", "dungeonModRitual"], "boss_name", scr_dungeon_get_boss_name(_x, _y));
    var _base_reward = ds_map_find_value(arg0, "Contract_Reward");
    var _reward_increase_multiplier = 1.25;
    var _reward_increase_multiplier_1day = 1.25;
    contract_reward = round(_base_reward);
    contract_reward_inc1 = round(((_base_reward * _reward_increase_multiplier) div 10) * 10);
    contract_reward_inc2 = round(((_base_reward * _reward_increase_multiplier_1day) div 10) * 10);
    scr_dialogue_set_text_variable("contractInfoReward", "reward", contract_reward);
    scr_dialogue_set_text_variable("contractRewardAccept", "increased_reward", contract_reward_inc1);
    scr_dialogue_set_text_variable("contractTimeDecrease", "increased_reward", contract_reward_inc2);
    scr_dialogue_contract_prepare_terms_time_text();
}

function scr_dialogue_contract_get_dungeon_boss_type()
{
    if (live_call())
        return global.live_result;
    
    var _dx = contract_dungeon_x;
    var _dy = contract_dungeon_y;
    var _type = scr_globaltile_dungeon_get("Boss_Type", _dx, _dy);
    return _type;
}

function scr_dialogue_contract_get_dungeon_size()
{
    if (live_call())
        return global.live_result;
    
    var _dx = contract_dungeon_x;
    var _dy = contract_dungeon_y;
    var _size = scr_globaltile_dungeon_get("dungeon_amountFloors", _dx, _dy);
    return _size;
}

function scr_dialogue_contract_calc_advance_amount()
{
    if (__is_undefined(contract_current))
        return 0;
    
    var _base_amount = ds_map_find_value(contract_current, "Contract_Reward") ?? 0;
    var _advance_amount = _base_amount * 0.4;
    
    if (scr_caravanUpgradeIsOpen("Network"))
        _advance_amount *= 1.5;
    
    return math_round(_advance_amount);
}

function scr_dialogue_contract_can_request_advance()
{
    var _contract_map = contract_current;
    var _amount = scr_dialogue_contract_calc_advance_amount();
    scr_dialogue_set_text_variable("contractAdvance", "advance", _amount);
    
    if (ds_map_find_value(_contract_map, "Prepaid") > 0)
        return false;
    
    if (scr_globaltile_reputation_perk_exists("advances"))
        return true;
    
    return false;
}

function scr_dialogue_contract_advance_requested()
{
    var _amount = scr_dialogue_contract_calc_advance_amount();
    ds_map_replace(contract_current, "Prepaid", _amount);
}

function scr_dialogue_contract_increase_reward(arg0)
{
    var _contract_map = contract_current;
    var _new_reward = 0;
    
    if (arg0)
    {
        ds_map_replace(_contract_map, "Contract_Deadline", 24);
        scr_dialogue_contract_prepare_terms_time_text();
        _new_reward = contract_reward_inc2;
    }
    else
    {
        scr_dialogue_contract_add_haggling_reputation(-25);
        _new_reward = contract_reward_inc1;
    }
    
    ds_map_replace(_contract_map, "Contract_Reward", round(_new_reward));
    scr_dialogue_contract_mark_increase_requested();
}

function scr_dialogue_contract_mark_increase_requested()
{
    var _contract_map = contract_current;
    
    if (!scr_contract_flag_check(_contract_map, UnknownEnum.Value_1))
        scr_contract_flag_set(_contract_map, UnknownEnum.Value_1);
}

function scr_dialogue_contract_add_haggling_reputation(arg0)
{
    var _gx = global.playerGridX;
    var _gy = global.playerGridY;
    arg0 = scr_globaltile_reputation_calc(arg0);
    scr_globaltile_reputation_update(arg0, _gx, _gy);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("haggling", arg0), _gx, _gy);
}

function scr_dialogue_contract_modify_reward(arg0, arg1)
{
    if (live_call(arg0, arg1))
        return global.live_result;
    
    var _contract_map = contract_current;
    var _current_value = ds_map_find_value(_contract_map, arg0);
    
    if (__is_undefined(_current_value))
        show_error("Undefied contract map reward parameter \"" + string(arg0) + "\"", true);
    
    var _new_value = _current_value;
    
    if (arg0 == "Contract_Reward")
        _new_value = _current_value * (1 + (arg1 / 100));
    else
        _new_value = _current_value + arg1;
    
    ds_map_replace(_contract_map, arg0, _new_value);
}

function scr_dialogue_contract_get_dungeon_name()
{
    return scr_dungeon_get_processed_name(contract_dungeon_x, contract_dungeon_y);
}

function scr_dialogue_contract_check_dungeon_type(arg0)
{
    var _dx = contract_dungeon_x;
    var _dy = contract_dungeon_y;
    var _type = scr_globaltile_dungeon_get("dungeon_type", _dx, _dy);
    
    if (_type == arg0)
        return true;
    
    return false;
}

function scr_dialogue_contract_get_dungeon_modificator()
{
    var _dx = contract_dungeon_x;
    var _dy = contract_dungeon_y;
    var _modificator = scr_globaltile_dungeon_get("dungeon_modification", _dx, _dy, "N/A");
    return _modificator;
}

function scr_dialogue_contract_check_any_dungeon_modifications()
{
    var _modificator = scr_dialogue_contract_get_dungeon_modificator();
    
    if (_modificator == "N/A")
        return false;
    
    return true;
}

function scr_dialogue_contract_can_request_increase()
{
    var _contract_map = contract_current;
    
    if (scr_contract_flag_check(_contract_map, UnknownEnum.Value_1))
        return false;
    
    return true;
}

function scr_dialogue_contract_was_prepaid()
{
    var _contract_map = contract_current;
    
    if (ds_map_find_value(_contract_map, "Prepaid") > 0)
        return true;
    
    return false;
}

function scr_dialogue_contract_take()
{
    var _location = scr_globaltile_get("Owner");
    
    if (_location == "Osbrook")
    {
        if (!scr_quest_get_progress("GatheringCaravan", "GatheringCaravan_Contracts"))
            scr_quest_set_progress("GatheringCaravan", "GatheringCaravan_Contracts", 0);
    }
    
    scr_contract_take(contract_current, global.playerGridX, global.playerGridY, true);
}

function scr_dialogue_contract_finish(arg0 = false)
{
    if (arg0)
        ds_map_set(contract_current, "isComplete", true);
    
    if (scr_contract_flag_check(contract_current, UnknownEnum.Value_2))
        ds_map_replace(global.characterDataMap, "mannshire_contract_boost", false);
    
    scr_contract_finish(contract_current);
}

function scr_dialogue_contract_break()
{
    if (!steam_get_achievement("My_Precious"))
    {
        with (o_inv_slot)
        {
            if (ds_map_find_value(data, "is_quest_item"))
            {
                scr_steam_achivment("My_Precious");
                break;
            }
        }
    }
    
    scr_contract_delete(contract_current, false);
}

function scr_dialogue_contract_check_owner_npc()
{
    if (!instance_exists(owner))
        return false;
    
    var _contract_map = contract_current;
    var _name = object_get_name(owner.object_index);
    
    if (ds_map_find_value(_contract_map, "Owner_Name") == _name)
        return true;
    
    return false;
}

function scr_dialogue_contract_check_taken()
{
    if (__is_undefined(contract_current))
        return false;
    
    if (ds_map_find_value(contract_current, "isTaken"))
        return true;
    
    return false;
}

function scr_dialogue_contract_prepare_trophy_text()
{
    var _x = contract_dungeon_x;
    var _y = contract_dungeon_y;
    var _boss_name = scr_dungeon_get_boss_name(_x, _y);
    scr_dialogue_set_text_variable("contractRewardTrophy_pc", "boss_name", _boss_name);
}

function scr_dialogue_contract_roll_time_decrease(arg0 = 50)
{
    var _x = contract_dungeon_x;
    var _y = contract_dungeon_y;
    var _result = false;
    
    with (owner)
    {
        if (!instance_is(self, 4563))
            break;
        
        var _contract_index = scr_globaltile_dungeon_get("contract_map", _x, _y);
        var _seed = (global.seed + (_contract_index * 795203)) & 2147483647;
        random_set_seed(_seed);
        _result = scr_chance_value(arg0);
        randomize();
    }
    
    return _result;
}

enum UnknownEnum
{
    Value_1 = 1,
    Value_2
}
