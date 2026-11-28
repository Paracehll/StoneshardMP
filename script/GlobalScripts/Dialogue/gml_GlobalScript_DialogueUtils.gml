global.__dialogue_reward_instance = -4;
global.__dialogue_last_item_checked = -4;

function dialogue_check_chardata(arg0, arg1 = undefined)
{
    if (!__is_undefined(arg1))
        ds_map_set(global.characterDataMap, arg0, arg1);
    
    return ds_map_find_value(global.characterDataMap, arg0);
}

function dialogue_check_trades()
{
    with (owner)
    {
        if (instance_is(self, 4563) && !scr_npc_get_global_info("is_quest"))
            return can_trade_array[time_period];
    }
    
    return false;
}

function scr_dialogue_get_root_name()
{
    if (instance_exists(o_dialogue))
        return global.dialogue_current.RootFragment;
    
    return undefined;
}

function scr_dialogue_check_faith_is_common()
{
    var _race = scr_atr("raceKey");
    
    if (_race == "Dwarf" || _race == "Elf")
        return false;
    
    return true;
}

function scr_dialogue_change_context(arg0, arg1 = undefined, arg2 = undefined)
{
    if (live_call(arg0, arg1, arg2))
        return global.live_result;
    
    with (o_dialogue)
    {
        var _ctx_current = dialog_id;
        var _ctx_replacement = undefined;
        var _root_fragment = scr_dialogue_get_root_name();
        array_push(dialog_context_stack, 
        {
            context: _ctx_current,
            topic: _root_fragment
        });
        
        if (__is_undefined(arg2))
            arg2 = _ctx_current.Variables;
        
        if (is_string(arg0))
        {
            with (owner)
                _ctx_replacement = scr_dialogue_context_create(arg0, arg2);
        }
        else if (is_struct(arg0))
        {
            _ctx_replacement = arg0;
        }
        
        dialog_id = _ctx_replacement;
        scr_dialogue_context_set(dialog_id);
        
        if (__is_undefined(arg1))
            arg1 = scr_dialogue_get_root_name();
        
        scr_dialogue_advance(arg1);
        block_event = true;
    }
}

function scr_dialogue_exit_context()
{
    with (o_dialogue)
    {
        var _stack = dialog_context_stack;
        
        if (array_length(_stack) == 0)
            return false;
        
        var _context_fallback = array_pop(_stack);
        var _dialog_context = _context_fallback.context;
        var _dialog_topic = _context_fallback.topic;
        dialog_id = _dialog_context;
        scr_dialogue_context_set(dialog_id);
        scr_dialogue_advance(_dialog_topic);
        return true;
    }
    
    return false;
}

function scr_dialogue_is_first_talk(arg0 = -1)
{
    if (arg0 == -1 && instance_exists(o_dialogue))
        arg0 = scr_dialogue_get_root_name();
    
    if (!is_string(arg0))
        exit;
    
    var _key = "Dialogue_FirstTalk_" + arg0;
    
    if (scr_dialogue_complete(_key))
        return false;
    
    return true;
}

function scr_dialogue_set_first_talk(arg0 = true, arg1 = -1)
{
    if (arg1 == -1 && instance_exists(o_dialogue))
        arg1 = scr_dialogue_get_root_name();
    
    if (!is_string(arg1))
        exit;
    
    var _key = "Dialogue_FirstTalk_" + arg1;
    debug_print("First talk key", _key, "set to", arg0);
    scr_dialogue_complete(_key, arg0);
}

function dialogue_check_is_npc()
{
    return instance_is(owner, 4563);
}

function scr_dialogue_check_npc_worktime()
{
    if (!instance_is(owner, 4563))
        return false;
    
    var _time = owner.time_period;
    
    if ((_time == 0 || _time == 1) && (ds_map_find_value(global.timeDataMap, "hours") >= 7 && ds_map_find_value(global.timeDataMap, "hours") < 22))
        return true;
    
    return false;
}

function scr_class_check_perk(arg0)
{
    var _perk_object = __asset_get_index("o_perk_" + arg0);
    
    if (!object_exists(_perk_object) || !object_is_ancestor(_perk_object, o_perks))
        return false;
    
    return instance_exists(_perk_object);
}

function scr_dialogue_check_time(arg0, arg1, arg2 = 0, arg3 = 0)
{
    var current = (ds_map_find_value(global.timeDataMap, "hours") * 10000) + (ds_map_find_value(global.timeDataMap, "minutes") * 100 * ds_map_find_value(global.timeDataMap, "seconds"));
    
    if (is_string(arg1))
    {
        var args = string_split(arg1, ":", true, 3);
        arg1 = scr_real_lite(array_try_get(args, 0));
        arg2 = scr_real_lite(array_try_get(args, 1));
        arg3 = scr_real_lite(array_try_get(args, 2));
    }
    
    var given = (arg1 * 10000) + (arg2 * 100) + arg3;
    
    if (arg0)
        return given > current;
    
    return given < current;
}

function scr_dialogue_take_money(arg0, arg1 = true)
{
    var _caravan_stash = false;
    
    if (scr_caravanPositionGetDistance() == 0)
        _caravan_stash = true;
    
    scr_gold_write_off(arg0, undefined, false, _caravan_stash);
    scr_characterGoldSpend("spentDialogues", arg0);
    
    if (arg1)
    {
        with (o_dialogue)
        {
            if (instance_is(owner, 4563))
            {
                var _data = scr_trade_find_item_data(owner, 4499);
                
                if (!__is_undefined(_data))
                {
                    var _current_stack = ds_map_find_value(_data, "Stack");
                    var _new_stack = _current_stack + arg0;
                    ds_map_replace(_data, "Stack", _new_stack);
                    owner.gold = _new_stack;
                }
            }
        }
    }
}

function scr_dialogue_check_time_range(arg0, arg1)
{
    assert(is_string(arg0) && is_string(arg1), "Invalid time format types");
    var _current = scr_timeGetTimestamp();
    
    while (string_char_at(arg0, 1) == "0")
        arg0 = string_delete(arg0, 1, 1);
    
    while (string_char_at(arg1, 1) == "0")
        arg1 = string_delete(arg1, 1, 1);
    
    var _parts = string_split_custom(arg0, ":");
    var _hours = scr_real_lite(array_try_get(_parts, 0));
    var _minutes = scr_real_lite(array_try_get(_parts, 1));
    _parts = string_split_custom(arg1, ":");
    var _hours_b = scr_real_lite(array_try_get(_parts, 0));
    var _minutes_b = scr_real_lite(array_try_get(_parts, 1));
    var _given_a = scr_timeCreateTimestamp(_hours, _minutes);
    var _given_b = scr_timeCreateTimestamp(_hours_b, _minutes_b);
    
    if (_given_b < _given_a)
        return _current >= _given_a || _current <= _given_b;
    
    return _current >= _given_a && _current <= _given_b;
}

function scr_dialogue_check_money(arg0)
{
    if (is_numeric(arg0) && instance_exists(o_player))
    {
        var _gold = o_player.gold;
        var _all_money = o_player.all_money;
        var _result = false;
        var _caravan_stash = false;
        
        if (scr_caravanPositionGetDistance() == 0)
            _caravan_stash = true;
        
        if (scr_gold_count(false, false, _caravan_stash) >= arg0)
            _result = true;
        
        o_player.gold = _gold;
        o_player.all_money = _all_money;
        return _result;
    }
    
    return false;
}

function scr_dialogue_check_item(arg0, arg1 = UnknownEnum.Value_0)
{
    global.__dialogue_last_item_checked = -4;
    var _result = scr_instance_exists_item(arg0, "array", false, arg1);
    
    if (array_length(_result) == 0)
        return false;
    
    var _item_data = array_first(_result);
    
    with (o_inv_consum)
    {
        if (data == _item_data)
        {
            global.__dialogue_last_item_checked = id;
            break;
        }
    }
    
    return true;
}

function scr_dialogue_check_item_caravan_stash(arg0)
{
    return scr_instance_exists_item(arg0, "count", false, UnknownEnum.Value_2, "quality", false) != 0;
}

function scr_dialogue_get_last_item_checked()
{
    with (global.__dialogue_last_item_checked)
        return id;
    
    return -4;
}

function scr_dialogue_remove_item(arg0 = global.__dialogue_last_item_checked, arg1 = false)
{
    if (arg0 != -4 && scr_instance_exists_item(arg0))
    {
        if (arg1)
        {
            var _number = -1;
            var _instance = -4;
            
            with (arg0)
            {
                if (max_charge > 0 && charge > _number)
                {
                    _instance = id;
                    _number = charge;
                }
            }
            
            if (_instance != -4)
            {
                with (_instance)
                    scr_item_destroy();
                
                exit;
            }
        }
        
        scr_delete_item(arg0);
    }
}

function scr_dialogue_control_fragment_reputation(arg0)
{
    if (!scr_dialogue_fragment_spec_check(arg0, "reputation"))
        exit;
    
    var _args = scr_dialogue_fragment_spec_get_extra(arg0, "reputation", true);
    var _location_name = string(array_try_get(_args, 0));
    var _location = scr_glmap_getLocation(_location_name);
    assert(is_struct(_location), "Unknown location \"{0}\" in fragment \"{1}\"", _location_name, arg0);
    var _raw_amount = scr_real_lite(array_try_get(_args, 1));
    var _amount = scr_globaltile_reputation_calc(_raw_amount);
    
    if (_amount == 0)
        exit;
    
    debug_print("Dialogue reputation change:", arg0, _args, _location);
    var _gx = _location.x;
    var _gy = _location.y;
    var _log = scr_settlementReputationLogCreate("dialogue", _amount);
    scr_globaltile_reputation_update(_amount, _gx, _gy);
    scr_globaltile_reputation_log(_log, _gx, _gy);
}

function scr_dialogue_control_cutscene_start(arg0)
{
    if (scr_dialogue_fragment_spec_check(arg0, "cutscene"))
    {
        debug_print("Cutscene Fragment: " + string(arg0));
        scr_cutscene_start();
    }
}

function scr_dialogue_check_reputation(arg0, arg1)
{
    var _glLocation = scr_glmap_getLocation(arg0);
    var _x = _glLocation.x;
    var _y = _glLocation.y;
    var _reputation = scr_globaltile_get("reputation", _x, _y);
    
    if (is_string(arg1))
    {
        if (arg1 == "hatred")
        {
            if (scr_globaltile_reputation_get_tier(_x, _y) == arg1)
                return true;
            
            return false;
        }
        
        var _range = scr_settlementReputationTierGetRange(arg1);
        
        if (_range[0] >= 0 && _reputation >= _range[0])
            return true;
    }
    else if (is_numeric(arg1) && _reputation >= arg1)
    {
        return true;
    }
    
    return false;
}

function scr_dialogue_check_reputation_name(arg0, arg1)
{
    return scr_globaltile_reputation_get_tier() == arg1;
}

function scr_dialogue_check_skill(arg0)
{
    if (object_is_ancestor(arg0, o_skill))
    {
        var _name = object_get_name(arg0);
        var _new_index = __asset_get_index(_name + "_ico");
        
        if (object_exists(_new_index))
            arg0 = _new_index;
    }
    
    return instance_exists(arg0) && arg0.is_open;
}

function scr_dialogue_render_get_speaker_info(arg0)
{
    var _containter = instance_is(self, 70) ? dialogContainer : id;
    var _monologue = _containter.is_monologue;
    var _name, _avatar, _color;
    
    if (_monologue)
    {
        _name = scr_id_get_name(_containter);
        _avatar = _containter.avatar;
        _color = scr_dialog_get_name_color(_containter);
    }
    else if (instance_is(arg0, 5376) && !_monologue)
    {
        _name = arg0.name;
        _avatar = arg0.avatar;
        _color = scr_dialog_get_name_color(arg0);
    }
    else
    {
        _name = _containter.name;
        _avatar = _containter.avatar;
        _color = scr_dialog_get_name_color(arg0, _avatar);
    }
    
    return 
    {
        name: _name,
        avatar: _avatar,
        color: _color
    };
}

function scr_dialogue_time_warp(arg0 = true, arg1 = 1, arg2 = 0)
{
    if (arg0)
        return scr_timeUpdate(0, arg2, arg1);
    
    var current_hours = ds_map_find_value(global.timeDataMap, "hours");
    var current_minutes = ds_map_find_value(global.timeDataMap, "minutes");
    var next = (arg1 * timeHourMinutes) + arg2;
    var current = (current_hours * timeHourMinutes) + current_minutes;
    var diff = next - current;
    
    if (diff <= 0)
        diff += timeDayMinutes;
    
    scr_timeUpdate(0, diff, 0);
}

function scr_dialogue_check_branch_complete(arg0, arg1 = 0)
{
    var _next = dialogue_fragment_flow_next(arg0, UnknownEnum.Value_1);
    
    if (is_array(_next))
    {
        for (var i = 0; i < array_length(_next); i++)
        {
            var _option = _next[i];
            
            if (!scr_dialogue_check_branch_complete(_option, arg1 + 1))
                return false;
        }
    }
    else if (!scr_dialogue_fragment_is(arg0, "text"))
    {
        if (scr_dialogue_fragment_is(arg0, "end"))
            return true;
        
        return scr_dialogue_check_branch_complete(dialogue_fragment_flow_next(arg0, UnknownEnum.Value_1), arg1 + 1);
    }
    
    if (!scr_dialogue_fragment_is_removeable(arg0))
        return true;
    
    return scr_dialogue_complete(arg0);
}

function scr_dialogue_check_item_equipped(arg0)
{
    with (o_inv_slot)
    {
        if (equipped)
        {
            if ((is_real(arg0) && object_index == arg0) || ds_map_find_value(data, "idName") == arg0)
                return true;
        }
    }
    
    return false;
}

function scr_dialogue_set_option_lock(arg0, arg1)
{
    with (o_dialogue)
        variable_struct_set(options_blocked, arg0, arg1);
}

function scr_dialogue_set_alias(arg0, arg1)
{
    with (o_dialogue)
        variable_struct_set(options_aliases, arg0, arg1);
}

function scr_dialogue_jump_fragment(arg0)
{
    with (o_dialogue)
    {
        scr_dialogue_advance(arg0);
        block_event = true;
    }
}

function scr_dialogue_set_text_variable(arg0, arg1, arg2, arg3 = false)
{
    if (live_call(arg0, arg1, arg2, arg3))
        return global.live_result;
    
    with (o_dialogue)
    {
        if (is_array(arg0))
        {
            var _count = array_length(arg0);
            
            for (var i = 0; i < _count; i++)
                scr_dialogue_set_text_variable(arg0[i], arg1, arg2);
            
            exit;
        }
        
        if (dialogue_fragment_has_alias_key(arg0) && !arg3)
        {
            var _alias_key = dialogue_fragment_get_alias_key(arg0);
            scr_dialogue_set_text_variable(_alias_key, arg1, arg2, true);
        }
        
        var _variables = variable_struct_get(text_variables, arg0);
        
        if (__is_undefined(_variables))
        {
            _variables = [];
            variable_struct_set(text_variables, arg0, _variables);
        }
        
        array_push(_variables, [arg1, arg2]);
    }
}

function scr_dialogue_apply_text_variables(arg0, arg1)
{
    if (live_call(arg0, arg1))
        return global.live_result;
    
    if (!is_string(arg1))
        return arg1;
    
    if (dialogue_fragment_has_alias_key(arg0))
        arg0 = dialogue_fragment_get_alias_key(arg0);
    
    if (instance_exists(o_player))
        arg1 = scr_replace_contract_text(arg1, o_player.name, "%name%");
    
    with (o_dialogue)
    {
        var _variables = variable_struct_get(text_variables, arg0);
        
        if (__is_undefined(_variables))
            break;
        
        var _count = array_length(_variables);
        var i = _count - 1;
        
        while (i >= 0)
        {
            var _replacement = _variables[i];
            var _key = "%" + string(_replacement[0]) + "%";
            var _value = string(_replacement[1]);
            arg1 = scr_replace_contract_text(arg1, _value, _key);
            i--;
        }
    }
    
    return arg1;
}

function scr_dialogue_get_option_lock(arg0)
{
    with (o_dialogue)
        return variable_struct_get(options_blocked, arg0) ?? false;
}

function scr_dialogue_npc_change_animation(arg0)
{
    with (instance_is(self, 4563) ? id : o_dialogue.speaker_instance)
    {
        if (is_numeric(arg0) && sprite_exists(arg0))
        {
            scr_npc_change_animation(arg0);
        }
        else
        {
            state = "idle";
            scr_update_FSM_NPC();
        }
    }
}

function scr_dialogue_is_brewery_cleared()
{
    if (0 || global.playerGridX == -4)
        return false;
    
    var _brewery = scr_glmap_getLocation("OsbrookBrewery");
    var _npcKilled = scr_globaltile_get("npcKilled", _brewery.x, _brewery.y);
    return _npcKilled > 0;
}

function scr_dialogue_brewery_discard_brewer_route()
{
    if (room == r_OakenBreweryFree || scr_dialogue_complete("__brewery_route_ruined"))
        exit;
    
    scr_dialogue_complete("__brewery_route_ruined", true);
    
    if (scr_quest_get_active("BanditFarm"))
        scr_quest_discard("BanditFarm", true);
    
    if (scr_quest_get_active("Brewery"))
    {
        var _change = false;
        
        if (scr_quest_get_progress("Brewery", "BreweryHelp") >= 0)
        {
            scr_quest_set_progress("Brewery", "BreweryHelp", -2);
            _change = true;
        }
        
        if (scr_quest_get_progress("Brewery", "BreweryClear") <= 0)
        {
            scr_quest_set_progress("Brewery", "BreweryClear", 0);
            _change = true;
        }
        
        if (_change)
            scr_journalDiaryUpdate(ds_map_find_value(global.questsDataMap, "Brewery"), true);
    }
}

function scr_dialogue_verren_guinnel_is_at_house()
{
    with (o_verren_brynn)
    {
        if (sprite_index == s_VerrenNPC_waiting_door && scr_tile_distance(id, 154169) <= 1)
            return true;
    }
    
    return false;
}

function scr_dialogue_is_troll_alive()
{
    return scr_quest_get_progress("TrollHunt", "TrollHunt_KillTroll") <= 0;
}

function scr_dialogue_quest_update_journal(arg0)
{
    scr_journalDiaryUpdate(ds_map_find_value(global.questsDataMap, arg0), true);
}

function scr_dialogue_TrollHunt_update_location()
{
    var _troll = scr_glmap_getLocation("TrollTower");
    
    if (!_troll)
        exit;
    
    var _tx = _troll.x;
    var _ty = _troll.y;
    
    if (scr_globaltile_get("room_type", _tx, _ty) == "r_TrollTowerMid_Pre")
        scr_globaltile_reset(_tx, _ty, 75, "TrollTowerSpawn");
}

function scr_dialogue_open_trade()
{
    with (o_dialogue)
    {
        if (!instance_is(owner, 4563))
            exit;
        
        dialogue_ended = true;
        
        with (owner)
            event_user(14);
        
        instance_destroy();
    }
}

function scr_dialogue_prepare_crime_punishment()
{
    var _owner = scr_glmap_getOwnerLocation();
    var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
    var _time = scr_globalFraction(_faction, "Crime Status");
    var _penalty = scr_globalFraction(_faction, "Penalty");
    scr_dialogue_variable_set("Penalty", _penalty);
    scr_dialogue_variable_set("TimeDuration", _time);
    scr_dialogue_set_text_variable("guard_punish_fine", "fine", _penalty);
    scr_dialogue_set_text_variable("guard_punish_nofine", "fine", _penalty);
    scr_dialogue_set_text_variable("guard_punish_prison", "prison", _time);
    scr_dialogue_complete("guard_punish_nofine", false);
    scr_gold_count(false);
}

function scr_dialogue_cutscene_sequence_add()
{
    var _args = [];
    
    for (var i = 2; i < argument_count; i++)
    {
        var _value = argument[i];
        
        if (dialogue_is_variable(_value))
            _value = scr_dialogue_variable_get(dialogue_parse_variable_name(_value));
        
        array_push(_args, _value);
    }
    
    with (o_dialogue)
    {
        array_push(cutscene_sequences, 
        {
            script: argument[1],
            instance: argument[0],
            args: _args
        });
    }
}

function scr_dialogue_turn_wrapper(arg0, arg1)
{
    var _path = 0;
    target_x = scr_round_cell(arg0);
    target_y = scr_round_cell(arg1);
    force_move = true;
    step = 0;
    _path = scr_get_path_mp_coord(target_x, target_y);
    var _can_next_step;
    
    if (path_exists(_path))
    {
        if (instance_is(self, 5376))
        {
            force_move = true;
            step = 0;
            _can_next_step = scr_turn(path_get_x(_path, 1), path_get_y(_path, 1));
        }
        else
        {
            _can_next_step = scr_turn_npc(path_get_x(_path, 1), path_get_y(_path, 1));
        }
        
        path_delete(_path);
    }
    else
    {
        _can_next_step = false;
    }
    
    if (!_can_next_step || (scr_round_cell(x) == scr_round_cell(arg0) && scr_round_cell(y) == scr_round_cell(arg1)))
    {
        force_move = false;
        return true;
    }
    
    return false;
}

function scr_dialogue_cutscene_seq_start_walk(arg0, arg1, arg2)
{
    if (!instance_exists(arg0))
        exit;
    
    scr_dialogue_cutscene_sequence_add(arg0, scr_dialogue_turn_wrapper, arg1, arg2);
}

function scr_dialogue_reward_begin()
{
    var _container = scr_guiCreateContainer(global.guiBaseContainerVisible, 4762);
    global.__dialogue_reward_instance = _container;
    return _container;
}

function scr_dialogue_reward_add_item(arg0)
{
    var _container = global.__dialogue_reward_instance;
    
    if (!instance_exists(_container))
        _container = scr_dialogue_reward_begin();
    
    var _item_instance = -4;
    
    with (_container)
    {
        if (is_string(arg0))
            _item_instance = scr_inventory_add_weapon(arg0);
        else
            _item_instance = scr_inventory_add_item(arg0);
    }
    
    return _item_instance;
}

function scr_dialogue_check_player_sex(arg0)
{
    var _sex = string_lower(string(scr_atr("sexKey")));
    
    if (_sex == string_lower(arg0))
        return true;
    
    return false;
}

function scr_dialogue_reward_discard_globals()
{
    global.__dialogue_last_item_checked = -4;
    global.__dialogue_reward_instance = -4;
}

function scr_dialogue_reveal_papermap_location_area(arg0, arg1 = 2, arg2 = 2, arg3 = true)
{
    var _locationData = scr_glmap_getLocation(arg0);
    
    if (_locationData)
        scr_dialogue_reveal_papermap_area(_locationData.x, _locationData.y, arg1, arg2, arg3);
}

function scr_dialogue_reveal_papermap_area(arg0, arg1, arg2 = 2, arg3 = 2, arg4 = true)
{
    if (arg3 > 0)
    {
        var _tilesArray = scr_globalmapMarkPOI(arg0, arg1, arg3);
        var _tilesArrayLength = array_length(_tilesArray);
    }
    
    if (arg2 > 0)
        scr_globalmapPaperUpdateRadius(arg0, arg1, arg2, arg4);
}

function scr_dialogue_check_caravan_travel_blockers(arg0 = true)
{
    var _cause = undefined;
    
    if (scr_caravanFollowerEventDarrelFodderCheckActive())
    {
        _cause = "caravanTravelAbsentDarrel";
        
        with (o_npc_darrel_caravan)
        {
            if (state != "transition")
                _cause = "caravanTravelPendingDarrel";
        }
    }
    else if (scr_caravanFollowerEventAldaHuntCheckActive() || scr_caravanFollowerPerksGetValue("Reconnaisance", "is_activated") || scr_caravanEventExists("alda_den") || scr_caravanFollowerEventAldaHuntCheckComplete())
    {
        _cause = "caravanTravelAbsentAlda";
        
        with (o_npc_alda_caravan)
        {
            if (state != "transition")
                _cause = "caravanTravelPendingAlda";
        }
    }
    else if (scr_caravanFollowerPerkForayIsActive() || scr_caravanFollowerEventLeifGambleCheckActive())
    {
        _cause = "caravanTravelAbsentLeif";
        
        with (o_npc_leif_caravan)
        {
            if (state != "transition")
                _cause = "caravanTravelPendingLeif";
        }
    }
    
    if (is_string(_cause))
    {
        if (arg0)
            scr_dialogue_set_alias("CARAVAN_TRAVEL_BLOCKER_CAUSE", _cause);
        
        return true;
    }
    
    return false;
}

function scr_dialogue_check_uncomplete_all(arg0)
{
    var _dialog_data = variable_struct_get(global.__dialogue_flow_data, arg0);
    
    if (__is_undefined(_dialog_data))
    {
        print("Unknown dialogue \"" + string(arg0) + "\"");
        exit;
    }
    
    var _fragments = _dialog_data.Fragments;
    var _flow_keys = variable_struct_get_names(_fragments);
    var _key_count = array_length(_flow_keys);
    
    var _callback = function(arg0)
    {
        if (is_string(arg0) && scr_dialogue_fragment_is(arg0, "text") && scr_dialogue_complete(arg0))
            scr_dialogue_complete(arg0, false);
    };
    
    var j = _key_count - 1;
    
    while (j >= 0)
    {
        var _lhs = _flow_keys[j];
        var _rhs = variable_struct_get(_fragments, _lhs);
        _callback(_lhs);
        
        if (is_array(_rhs))
            array_foreach(_rhs, _callback, 0, array_length(_rhs));
        else
            _callback(_rhs);
        
        j--;
    }
    
    scr_dialogue_set_first_talk(false, arg0);
}

function scr_dialogue_perform_autosave()
{
    with (o_player)
    {
        var _x = bbox_left;
        var _y = bbox_top;
        
        with (instance_create_depth(_x, _y, 0, o_autosave_trigger))
            event_perform(ev_step, ev_step_normal);
    }
}

function scr_dialogue_contract_get_village_hostages()
{
    var _contract_list = global.contractsDataList;
    var _contract_count = ds_list_size(_contract_list);
    var _current_location = scr_globaltile_get_tile_tag();
    var _result = [];
    var i = _contract_count - 1;
    
    while (i >= 0)
    {
        var _contract_map = ds_list_find_value(_contract_list, i);
        
        if (__is_undefined(_contract_map) || !ds_map_find_value(_contract_map, "isActive") || ds_map_find_value(_contract_map, "isComplete"))
        {
        }
        else if (_current_location == ds_map_find_value(_contract_map, "Village_xy") && ds_map_find_value(_contract_map, "Save_NPC") != -4)
        {
            var _object_index = __asset_get_index(ds_map_find_value(_contract_map, "Save_NPC"));
            
            if (object_exists(_object_index))
                array_push(_result, _object_index);
        }
        
        i--;
    }
    
    return _result;
}

function scr_dialogue_contract_hostage_mark_rescued(arg0, arg1)
{
    with (arg0)
    {
        if (instance_is(self, 4563))
        {
            var _data = scr_npc_get_global_data();
            
            if (_data != -4)
                ds_map_set(_data, "hostageRescuedReward", arg1);
        }
    }
}

function scr_dialogue_contract_hostage_check_rescued(arg0)
{
    with (arg0)
    {
        if (instance_is(self, 4563))
        {
            var _data = scr_npc_get_global_data();
            
            if (_data != -4 && ds_map_find_value(_data, "hostageRescuedReward"))
                return true;
        }
    }
    
    return false;
}

function scr_dialogue_npc_discard_rumor()
{
    with (owner)
    {
        if (ds_list_size(news_list) > 0)
            ds_list_delete(news_list, 0);
        
        rumor_id = undefined;
    }
}

function scr_instance_set_dialog_variables(arg0)
{
    if (__is_undefined(dialog_variables))
    {
        dialog_variables = arg0;
        exit;
    }
    
    var _keys = variable_struct_get_names(arg0);
    var _count = array_length(_keys);
    
    for (var i = 0; i < _count; i++)
    {
        var _key = _keys[i];
        variable_struct_set(dialog_variables, _key, variable_struct_get(arg0, _key));
    }
}

function scr_dialogue_is_location_open(arg0)
{
    var _location = scr_glmap_getLocation(arg0);
    
    if (_location)
    {
        if (scr_globaltile_get("isOpen", _location.x, _location.y))
            return true;
    }
    
    return false;
}

function scr_dialogue_cutscene_time_skip(arg0)
{
    with (o_player)
    {
        scr_atr_set_simple("localX", x);
        scr_atr_set_simple("localY", y);
    }
    
    with (o_cutscene_controller)
        checkTimeskipCutsceneFinish = true;
    
    scr_smoothSaveSleep(-4, 13, arg0, true, false, false, -4, room_speed, 0);
}

function scr_dialogue_prisoner_teleport_check_npc_prisoned()
{
    assert(instance_is(self, 9661));
    
    with (owner)
    {
        var _marker = instance_nearest(x, y, o_contract_prison_marker);
        
        if (instance_exists(_marker))
            return rectangle_in_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, _marker.bbox_left, _marker.bbox_top, _marker.bbox_right, _marker.bbox_bottom);
    }
    
    return false;
}

function scr_dialogue_prisoner_teleport_check_player_prisoned()
{
    with (o_player)
    {
        var _marker = instance_nearest(x, y, o_contract_prison_marker);
        
        if (instance_exists(_marker))
            return rectangle_in_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, _marker.bbox_left, _marker.bbox_top, _marker.bbox_right, _marker.bbox_bottom);
    }
    
    return false;
}

function scr_dialogue_prisoner_teleport_decide_npc(arg0, arg1)
{
    var a = false;
    var b = false;
    
    if (instance_is(arg0, 4563))
    {
        with (arg0)
            a = scr_npc_get_global_info("is_quest");
    }
    
    if (instance_is(arg1, 4563))
    {
        with (arg1)
            b = scr_npc_get_global_info("is_quest");
    }
    
    if (a && b)
        return choose(arg0, arg1);
    
    if (a)
        return arg0;
    
    if (b)
        return arg1;
    
    return -4;
}

function scr_dialogue_prisoner_teleport_check_start()
{
    var _npc = id;
    
    with (instance_nearest(x, y, o_contract_prison_marker))
    {
        if (!instance_is(_npc, 4563))
        {
            _npc = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, o_NPC, true, false);
            
            if (!instance_exists(_npc))
                break;
        }
        
        var _left = bbox_left - 26;
        var _top = bbox_top - 26;
        var _right = bbox_right + 26;
        var _bottom = bbox_bottom + 26;
        var _result = false;
        
        with (o_door)
        {
            if (rectangle_in_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, _left, _top, _right, _bottom))
            {
                if (scr_door_is_closed(id))
                {
                    _result = true;
                    break;
                }
            }
        }
        
        var _any_prisoners = false;
        
        with (o_player)
        {
            if (place_meeting(x, y, o_contract_prison_marker) || place_meeting(xprevious, yprevious, o_contract_prison_marker))
                _any_prisoners = true;
        }
        
        with (_npc)
        {
            if (place_meeting(x, y, o_contract_prison_marker) || place_meeting(xprevious, yprevious, o_contract_prison_marker))
                _any_prisoners = true;
        }
        
        if (_result && _any_prisoners)
        {
            target = other.id;
            alarm[0] = 1;
        }
    }
}

function scr_dialogue_npc_exists(arg0)
{
    with (arg0)
    {
        if (state != "transition")
            return true;
    }
    
    return false;
}

function scr_dialogue_cutscene_skill_cooldown(arg0, arg1 = -1)
{
    with (arg0)
    {
        var _map = ds_map_find_value(map_skills, skill);
        
        if (!__is_undefined(_map))
        {
            if (arg1 < 0)
                arg1 = ds_map_find_value(_map, "max_KD") ?? 0;
            
            ds_map_set(_map, "KD", arg1);
            return true;
        }
    }
    
    return false;
}

function scr_dialogue_cutscene_clear_player_effects()
{
    var _list = [259, 5204, 361, 5922];
    var i = array_length(_list) - 1;
    
    while (i >= 0)
    {
        with (_list[i])
        {
            if (is_player(owner) || is_player(target))
                instance_destroy();
        }
        
        i--;
    }
    
    scr_skills_tiles_cleaner();
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}
