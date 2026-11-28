global.dialogue_current = undefined;
global.dialogue_execution_flags = 0;
global.dialogue_fragment_flow_next_did_jump = false;

function scr_dialogue_context_create(arg0, arg1 = undefined)
{
    var _time = get_timer();
    var _dialogue_info = variable_struct_get(global.__dialogue_flow_data, arg0);
    
    if (__is_undefined(_dialogue_info))
    {
        debug_print("Couldn't find dialogue ID \"" + string(arg0) + "\"");
        exit;
    }
    
    var _strings = {};
    var _speakers = {};
    var _owner = id;
    var _context_struct = 
    {
        Fragments: _dialogue_info.Fragments,
        Scripts: _dialogue_info.Scripts,
        Specs: _dialogue_info.Specs,
        Monologue: _dialogue_info.Monologue,
        RootFragment: _dialogue_info.RootFragment,
        Sounds: {},
        Variables: arg1 ?? {},
        Speakers: _speakers,
        Strings: _strings,
        owner: _owner
    };
    var _fragment_keys = variable_struct_get_names(_context_struct.Fragments);
    var _fragment_count = array_length(_fragment_keys);
    var i = _fragment_count - 1;
    
    while (i >= 0)
    {
        var _key = _fragment_keys[i];
        variable_struct_set(_strings, _key, _key);
        i--;
    }
    
    if (instance_is(_owner, 4563))
    {
        if (scr_npc_can_study(_owner))
        {
            with (_owner)
            {
                var _answer = scr_skill_branch_study_answer(skill_branch_array);
                var _answer_count = array_length(_answer);
                
                for (i = 0; i < _answer_count; i++)
                    array_push(_fragment_keys, _answer[i]);
            }
            
            array_push(_fragment_keys, scr_skill_branch_get_npc_line(_owner));
        }
    }
    
    var _speaker_struct = _dialogue_info.Speakers;
    var _speaker_keys = variable_struct_get_names(_speaker_struct);
    var _count = array_length(_speaker_keys);
    var k = _count - 1;
    
    while (k >= 0)
    {
        var _speaker_key = _speaker_keys[k];
        var _fragments = variable_struct_get(_speaker_struct, _speaker_key);
        _fragment_count = array_length(_fragments);
        i = _fragment_count - 1;
        
        while (i >= 0)
        {
            var _fragment = _fragments[i];
            variable_struct_set(_speakers, _fragment, _speaker_key);
            i--;
        }
        
        k--;
    }
    
    scr_dialogue_context_set(_context_struct);
    
    if (instance_exists(_owner))
    {
        variable_struct_set(_context_struct, "__sex", variable_struct_get(_owner, "sex"));
        variable_struct_set(_context_struct, "__occupation", variable_struct_get(_owner, "occupation"));
        variable_struct_set(_context_struct, "__town", variable_struct_get(_owner, "town"));
        variable_struct_set(_context_struct, "__npc_name", scr_npc_dialogue_name_tag(_owner));
        var _faction = variable_struct_get(_owner, "town_faction");
        
        if (!is_string(_faction))
            _faction = variable_struct_get(_owner, "faction_key");
        
        variable_struct_set(_context_struct, "__faction_id", _faction);
    }
    
    if ((room != r_test && (0 || global.playerGridX == -4)) || arg0 == "prologue_tavern_1" || arg0 == "prologue_tavern_2" || arg0 == "npc_sergeant_hammer_ambush")
    {
        var _line_list = global.prologue_text;
        var _keys = variable_struct_get_names(_strings);
        var _key_count = array_length(_keys);
        var _len = ds_list_size(_line_list);
        
        try
        {
            i = _key_count - 1;
            
            while (i >= 0)
            {
                var _key = variable_struct_get(_strings, array_get(_keys, i));
                var _val = string_digits(_key);
                
                if (string_length(_key) != (string_length(_val) + 1))
                {
                }
                else
                {
                    variable_struct_set(_strings, _key, ds_list_find_value(_line_list, real(_val)));
                    
                    if (is_string(ds_list_find_value(global.dialog_voice, real(_val))))
                        variable_struct_set(_context_struct.Sounds, _key, __asset_get_index(ds_list_find_value(global.dialog_voice, real(_val))));
                }
                
                i--;
            }
        }
        catch (e)
        {
            debug_print("Dialogue load failed on string load", e.longMessage);
        }
    }
    else
    {
        var _keys = variable_struct_get_names(_strings);
        array_foreach(_keys, method(_context_struct, function(arg0)
        {
            variable_struct_set(Strings, arg0, scr_npc_dialogue_line_get_raw(arg0, __sex, __town, __occupation, __npc_name, __faction_id));
        }), 0, array_length(_keys));
    }
    
    return _context_struct;
}

function scr_dialogue_context_set(arg0)
{
    global.dialogue_current = arg0;
    global.dialogue_fragment_flow_next_did_jump = false;
    global.dialogue_execution_flags = UnknownEnum.Value_2;
}

function scr_dialogue_fragment_is(arg0, arg1)
{
    switch (arg1)
    {
        case "text":
            var _list = ["condition", "instruction", "jump", "hub"];
            var _index = 0;
            
            repeat (3)
            {
                if (string_starts_with(arg0, _list[_index++] + "_"))
                    return false;
            }
            
            return true;
            break;
        
        case "hub":
            if (scr_dialogue_fragment_spec_check(arg0, "hub"))
                return true;
            
            return false;
            break;
        
        case "script":
            if (string_starts_with(arg0, "instruction_") || string_starts_with(arg0, "condition_"))
                return true;
            
            return false;
            break;
        
        case "end":
            if (__is_undefined(arg0) || arg0 == "@dialogue_end")
                return true;
            
            return false;
            break;
        
        default:
            return string_starts_with(arg0, arg1 + "_");
    }
}

function scr_dialogue_fragment_is_generic(arg0, arg1)
{
    var _hash = string_pos("_HASH", arg0);
    
    if (_hash > 1)
        arg0 = string_copy(arg0, 1, _hash - 1);
    
    if (arg0 == arg1)
        return true;
    
    return false;
}

function scr_dialogue_fragment_strip_hash(arg0)
{
    var _hash = string_pos("_HASH", arg0);
    
    if (_hash > 1)
        arg0 = string_copy(arg0, 1, _hash - 1);
    
    return arg0;
}

function scr_dialogue_fragment_spec_check(arg0, arg1)
{
    var _specs = variable_struct_get(global.dialogue_current.Specs, arg0);
    
    if (is_struct(_specs) && variable_struct_get(_specs, arg1) != undefined)
        return true;
    
    return false;
}

function scr_dialogue_exec_flag(arg0)
{
    return (global.dialogue_execution_flags & arg0) != 0;
}

function dialogue_fragment_get_next(arg0)
{
    return variable_struct_get(global.dialogue_current.Fragments, arg0);
}

global.dialogue_conditonless_mode = false;

function dialogue_fragment_flow_next(arg0, arg1 = global.dialogue_execution_flags)
{
    global.dialogue_execution_flags = arg1;
    
    if (__is_undefined(arg0))
        return "@dialogue_end";
    
    var _next = dialogue_fragment_get_next(arg0);
    
    if (__is_undefined(_next))
        return "@dialogue_end";
    
    if (scr_dialogue_fragment_is(arg0, "jump"))
    {
        global.dialogue_fragment_flow_next_did_jump = true;
        return dialogue_fragment_process(_next);
    }
    
    if (fragment_has_embedded_instruction(arg0) && scr_dialogue_exec_flag(UnknownEnum.Value_8))
        fragment_eval_embedded_instruction(arg0);
    
    if (scr_dialogue_fragment_is(arg0, "script"))
    {
        if (scr_dialogue_fragment_spec_check(arg0, "action") && scr_bit_check(arg1, UnknownEnum.Value_32))
            return arg0;
        
        if (scr_dialogue_fragment_is(arg0, "instruction") && scr_dialogue_exec_flag(UnknownEnum.Value_8))
        {
            var _res = dialogue_eval_script(arg0) ?? 0;
            var _after = undefined;
            
            if (is_array(_next))
                _after = dialogue_fragment_process(_next[clamp(_res, 0, array_length(_next) - 1)]);
            else
                _after = dialogue_fragment_process(_next);
            
            return _after;
        }
        else if (scr_dialogue_fragment_is(arg0, "condition") && scr_dialogue_exec_flag(UnknownEnum.Value_4))
        {
            var _res = dialogue_eval_script(arg0) ?? 0;
            
            if (scr_dialogue_fragment_spec_check(arg0, "inverted"))
                _res = !_res;
            
            if (is_array(_next) && array_length(_next) == 2)
                debug_print("  Processing condition (branch)", string(arg0) + ", result: " + string(_res ? "true" : "false") + ", next fragment: \"" + string(_next[!_res]) + "\"", _next);
            else
                debug_print("  Processing condition (binary)", string(arg0) + ", result: " + string(_res ? "true" : "false") + ", next fragment: \"" + string(_res ? _next : undefined) + "\"");
            
            if (!is_array(_next))
            {
                return _res ? dialogue_fragment_process(_next) : undefined;
            }
            else
            {
                if (array_length(_next) == 2)
                    return dialogue_fragment_process(_next[!_res]);
                
                if (!_res)
                    return undefined;
            }
            
            return dialogue_fragment_process(_next);
        }
        else
        {
            if (is_array(_next))
            {
                for (var i = 0; i < array_length(_next); i++)
                {
                    var r = dialogue_fragment_process(_next[i]);
                    
                    if (!scr_dialogue_fragment_is(r, "end"))
                        return dialogue_fragment_process(r);
                }
                
                return "@dialogue_end";
            }
            
            return dialogue_fragment_process(_next);
        }
    }
    
    if (is_array(_next))
        return scr_dialogue_flow_process_options(_next);
    
    return dialogue_fragment_process(_next);
}

function scr_dialogue_flow_process_options(arg0)
{
    if (!is_array(arg0))
        return ["@dialogue_end"];
    
    var _option_count = array_length(arg0);
    var _options_list = [];
    
    for (var i = 0; i < _option_count; i++)
    {
        var _fragment = arg0[i];
        
        if (_fragment == "chat" && (!scr_check_news() || !owner.chat))
            continue;
        
        if (scr_dialogue_fragment_spec_check(_fragment, "unavailable"))
            continue;
        
        if (scr_dialogue_fragment_is(_fragment, "script") && !scr_dialogue_fragment_spec_check(_fragment, "action"))
        {
            _fragment = dialogue_fragment_flow_next(_fragment);
            
            if (scr_dialogue_fragment_is(_fragment, "end"))
                continue;
        }
        
        if (fragment_has_embedded_instruction(_fragment) && scr_dialogue_exec_flag(UnknownEnum.Value_4))
        {
            var _res = fragment_eval_embedded_instruction(_fragment);
            
            if (!__is_undefined(_res) && !_res)
                continue;
        }
        
        var _process_options = _fragment;
        var _process_options_count = 1;
        
        if (is_array(_process_options))
            _process_options_count = array_length(_process_options);
        else
            _process_options = [_process_options];
        
        for (var j = 0; j < array_length(_process_options); j++)
        {
            var _opt = _process_options[j];
            
            if (scr_dialogue_fragment_spec_check(_opt, "hub") && _opt != scr_dialogue_get_root_name())
            {
                _opt = dialogue_fragment_flow_next(_opt, UnknownEnum.Value_4);
                array_delete(_process_options, j, 1);
                
                if (is_array(_opt))
                {
                    var o;
                    
                    for (o = 0; o < array_length(_opt); o++)
                        array_insert(_process_options, o, _opt[o]);
                    
                    if (o > 0)
                        j += (o - 1);
                }
                else
                {
                    array_insert(_process_options, j, _opt);
                }
            }
        }
        
        for (var j = 0; j < array_length(_process_options); j++)
            array_push(_options_list, _process_options[j]);
    }
    
    if (array_length(_options_list) == 0)
        array_push(_options_list, "@dialogue_end");
    
    return _options_list;
}

function dialogue_fragment_process(arg0)
{
    if (scr_dialogue_fragment_spec_check(arg0, "randomizer"))
        return scr_dialogue_flow_process_randomize_option(arg0);
    
    if ((scr_dialogue_fragment_is(arg0, "text") && !scr_dialogue_fragment_spec_check(arg0, "hub")) || scr_dialogue_fragment_spec_check(arg0, "action"))
        return arg0;
    
    return dialogue_fragment_flow_next(arg0);
}

function dialogue_eval_script(arg0)
{
    var _script = variable_struct_get(global.dialogue_current.Scripts, arg0);
    
    if (__is_undefined(_script))
        return undefined;
    
    if (is_string(_script))
        _script = __asset_get_index(_script);
    
    if (is_method(_script) || script_exists(_script))
    {
        with (o_dialogue)
        {
            if (is_numeric(_script))
                return script_execute(_script);
            
            return method(id, _script)();
        }
    }
    
    return undefined;
}

function fragment_has_embedded_instruction(arg0)
{
    if (!is_string(arg0))
        return undefined;
    
    var _embed_name = "embedded_" + string(arg0);
    var _script = variable_struct_get(global.dialogue_current.Scripts, _embed_name);
    return !__is_undefined(_script);
}

function fragment_eval_embedded_instruction(arg0)
{
    if (!is_string(arg0))
        return undefined;
    
    var _embed_name = "embedded_" + string(arg0);
    var _script = variable_struct_get(global.dialogue_current.Scripts, _embed_name);
    
    if (!__is_undefined(_script))
        return dialogue_eval_script(_embed_name);
    
    return undefined;
}

function scr_dialogue_control_camera(arg0)
{
    if (live_call(arg0))
        return global.live_result;
    
    var _params = scr_dialogue_fragment_spec_get_extra(arg0, "set_camera", true);
    debug_print("Camera control", arg0, _params);
    
    if (!is_array(_params))
        return false;
    
    var _camera_target = array_try_get(_params, 0);
    var _x = scr_real_lite(array_try_get(_params, 1));
    var _y = scr_real_lite(array_try_get(_params, 2));
    var _change_speaker = scr_real_lite(array_try_get(_params, 3) ?? 1);
    var _lerp = scr_real_lite(array_try_get(_params, 4) ?? 1);
    
    if (_camera_target == "owner")
    {
        with (o_dialogue)
            _camera_target = owner;
    }
    
    if (is_numeric(_camera_target) && instance_exists(_camera_target))
    {
        scr_camera_set_target(_camera_target, _lerp, _x, _y);
        
        with (o_dialogue)
        {
            camera_target = _camera_target;
            
            if (_change_speaker)
            {
                speaker_instance = _camera_target;
                
                with (o_player)
                    scr_setside(_camera_target);
            }
        }
    }
}

function scr_dialogue_fragment_check_raise_flag(arg0)
{
    var _arguments = scr_dialogue_fragment_spec_get_extra(arg0, "raise", true);
    
    if (!is_array(_arguments) || array_length(_arguments) < 2)
        exit;
    
    var _variable_name = _arguments[0];
    var _variable_value = _arguments[1];
    debug_print("fragment flag raised:", _variable_name, _variable_value);
    scr_dialogue_variable_set(_variable_name, scr_string_try_parse_const(_variable_value));
}

function dialogue_get_string(arg0, arg1 = false)
{
    var _alias_key = undefined;
    var _flags = UnknownEnum.Value_0;
    var _str = "N/A";
    
    if (dialogue_fragment_has_alias_key(arg0))
    {
        _alias_key = dialogue_fragment_get_alias_key(arg0);
        
        if (is_string(_alias_key))
            arg0 = _alias_key;
    }
    else
    {
        arg0 = scr_dialogue_fragment_strip_hash(arg0);
    }
    
    if (string_starts_with(arg0, "warningSettlement") || string_starts_with(arg0, "warningCombat"))
        _flags |= UnknownEnum.Value_76;
    
    if (arg1)
    {
        switch (arg0)
        {
            case "continue":
            case "return":
            case "next":
            case "leave":
            case "back":
            case "chat":
            case "trade":
            case "learn":
            case "learn_nomoney":
            case "learn_exit":
            case "custom_learn":
            case "custom_learn_exit":
            case "custom_continue":
            case "custom_leave":
            case "rent_room":
                return scr_player_answer(arg0);
        }
    }
    
    var _strings = global.dialogue_current.Strings;
    
    if (!variable_struct_exists(_strings, arg0) || _flags)
    {
        var _line = scr_npc_dialogue_line_get(arg0, false, _flags);
        variable_struct_set(_strings, arg0, _line);
    }
    
    _str = variable_struct_get(_strings, arg0);
    
    if (is_array(_str))
    {
        var _count = array_length(_str);
        
        if (_count == 0)
            return undefined;
        
        _str = _str[irandom(_count - 1)];
    }
    
    if (_str == undefined && is_string(_alias_key))
        return _alias_key;
    
    return _str;
}

function dialogue_fragment_get_alias_key(arg0)
{
    with (o_dialogue)
    {
        if (!__is_undefined(variable_struct_get(options_aliases, arg0)))
            return variable_struct_get(options_aliases, arg0);
        
        if (scr_dialogue_fragment_spec_check(arg0, "alias"))
        {
            var _alias = scr_dialogue_fragment_spec_get_extra(arg0, "alias");
            
            if (is_array(_alias))
                _alias = _alias[0];
            
            return _alias;
        }
    }
    
    return undefined;
}

function dialogue_fragment_has_alias_key(arg0)
{
    return !__is_undefined(dialogue_fragment_get_alias_key(arg0));
}

function dialogue_is_variable(arg0, arg1 = 0)
{
    if (!is_string(arg0))
        return false;
    
    if (arg1 <= 0)
        arg1 = string_length(arg0);
    
    return string_char_at(arg0, 1) == "%" && string_char_at(arg0, arg1) == "%";
}

function dialogue_parse_variable_name(arg0, arg1 = string_length(arg0))
{
    return string_copy(arg0, 2, arg1 - 2);
}

function scr_dialogue_fragment_spec_get_extra(arg0, arg1, arg2 = false)
{
    var _spec = variable_struct_get(global.dialogue_current.Specs, arg0);
    
    if (!is_struct(_spec))
        return undefined;
    
    _spec = variable_struct_get(_spec, arg1);
    
    if (!is_array(_spec))
        return undefined;
    
    var _adjacent = "";
    
    if (array_length(_spec) > 1)
        return _spec;
    
    var _res = _spec[0];
    var _length = string_length(_res);
    var _semicolon_pos = string_pos(";", _res);
    
    if (_semicolon_pos > 0)
    {
        _adjacent = string_copy(_res, _semicolon_pos, _length);
        _res = string_delete(_res, _semicolon_pos, _length);
    }
    
    _length = string_length(_res);
    
    if (dialogue_is_variable(_res, _length))
    {
        var _vname = dialogue_parse_variable_name(_res, _length);
        _res = scr_dialogue_variable_get(_vname) ?? _res;
    }
    
    if (is_string(_res))
    {
        if (__asset_get_index(_res) >= 0)
        {
            _res = __asset_get_index(_res);
        }
        else if (string_lower(_res) == "player")
        {
            _res = 5376;
        }
        else
        {
            try
            {
                _res = real(_res);
            }
            catch (e)
            {
            }
        }
    }
    
    if (arg2)
    {
        var _args = string_split(_adjacent, ";", false, infinity);
        _args[0] = _res;
        return _args;
    }
    
    return string(_res) + _adjacent;
}

function scr_dialogue_variable_get(arg0)
{
    return variable_struct_get(global.dialogue_current.Variables, arg0);
}

function scr_dialogue_variable_set(arg0, arg1)
{
    variable_struct_set(global.dialogue_current.Variables, arg0, arg1);
}

function dialogue_get_sound(arg0)
{
    return variable_struct_get(global.dialogue_current.Sounds, arg0);
}

function dialogue_get_speaker(arg0)
{
    return variable_struct_get(global.dialogue_current.Speakers, string(arg0));
}

function dialogue_get_avatar(arg0, arg1 = -4)
{
    var _speaker = dialogue_get_speaker(arg0);
    var _info = undefined;
    
    switch (_speaker)
    {
        case "Verren":
            _info = [6773, ds_list_find_value(global.prologue_text, 1)];
            
            if (0 || global.playerGridX == -4)
                _info[0] = 6772;
            
            break;
        
        case "Player":
            _info = [__asset_get_index(scr_atr("avatar")), ds_map_find_value(global.char_name, scr_atr("nameKey"))];
            break;
        
        case "Prologue_Guard":
            _info = [6770, ds_list_find_value(global.prologue_text, 58)];
            break;
        
        case "Archont":
            _info = [6777, ds_list_find_value(global.prologue_text, 2)];
            break;
        
        case "Smith":
        case "Smitch":
        case "Darrel":
            _info = 6774;
            
            if (0 || global.playerGridX == -4)
                _info = [_info, ds_list_find_value(global.prologue_text, 3)];
            
            break;
        
        case "Rynward":
        case "Merchant":
            _info = 6775;
            
            if (0 || global.playerGridX == -4)
                _info = [_info, ds_list_find_value(global.prologue_text, 4)];
            
            break;
        
        case "Alchemist":
        case "Ahruz":
            _info = 6776;
            
            if (0 || global.playerGridX == -4)
                _info = [_info, ds_list_find_value(global.prologue_text, 5)];
            
            break;
    }
    
    if (is_array(_info))
        return _info;
    
    if (instance_exists(arg1))
    {
        var _avatar = undefined;
        var _name = undefined;
        
        if (!instance_is(arg1, 3804))
        {
            _avatar = variable_struct_get(speaker_instance, "avatar");
            _name = variable_struct_get(speaker_instance, "name");
        }
        else
        {
            _avatar = variable_struct_get(arg1, "avatar");
            _name = variable_struct_get(arg1, "name");
        }
        
        if (__is_undefined(_avatar) || !sprite_exists(_avatar))
            _avatar = 9502;
        
        if (!is_string(_name))
            _name = "N/A";
        
        _info = [_avatar, _name];
    }
    else if (__is_undefined(_info))
    {
        _info = [9502, "N/A"];
    }
    
    return _info;
}

function scr_dialogue_fragment_is_removeable(arg0)
{
    if (scr_dialogue_fragment_spec_check(arg0, "generic") || scr_dialogue_fragment_spec_check(arg0, "technical"))
        return false;
    
    return true;
}

function dialogue_fragment_check_player_line_skippable(arg0)
{
    if (scr_dialogue_complete(arg0) && dialogue_get_speaker(arg0) == "Player")
    {
        if (scr_dialogue_fragment_is_removeable(arg0))
            return true;
    }
    
    return false;
}

global.dialogue_option_priorities = 
{
    trade: -100,
    tradeVogt: -100,
    contractGet_pc: -99,
    rent_room: -99,
    contractBreak_pc: -2,
    contractAccept_pc: -2,
    contractInfo_pc: -1,
    chat: 99,
    leave: 100,
    back: 100,
    contractAdvance_pc: 105
};

function scr_dialogue_sort_options(arg0)
{
    if (variable_global_exists("__smh_scr_dialogue_sort_options"))
    {
        if (global.__smh_scr_dialogue_sort_options)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_dialogue_sort_options", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    array_sort(arg0, method(
    {
        _list: arg0
    }, function(arg0, arg1)
    {
        var _default_priority = 0;
        var _x = variable_struct_get(global.dialogue_option_priorities, scr_dialogue_fragment_strip_hash(arg0)) ?? _default_priority;
        var _y = variable_struct_get(global.dialogue_option_priorities, scr_dialogue_fragment_strip_hash(arg1)) ?? _default_priority;
        
        if (scr_dialogue_fragment_spec_check(arg0, "priority"))
            _x = scr_real_lite(scr_dialogue_fragment_spec_get_extra(arg0, "priority"));
        
        if (scr_dialogue_fragment_spec_check(arg1, "priority"))
            _y = scr_real_lite(scr_dialogue_fragment_spec_get_extra(arg1, "priority"));
        
        if (scr_dialogue_fragment_is(arg0, "end"))
            _x = 100;
        
        if (scr_dialogue_fragment_is(arg1, "end"))
            _y = 100;
        
        var d = sign(_x - _y);
        
        if (d == 0)
        {
            if (scr_array_get_index(_list, arg0) < scr_array_get_index(_list, arg1))
                return -1;
            
            return 1;
        }
        
        return d;
    }));
    return arg0;
}

function scr_dialogue_debug_case_prepare_environment(arg0)
{
    var _context = scr_dialogue_context_create(arg0);
    
    if (__is_undefined(_context))
        exit;
    
    scr_dialogue_context_set(_context);
}

function scr_dialogue_debug_case_handle_fragment(arg0)
{
    if (argument_count > 1)
    {
        var _index = 0;
        
        repeat (argument_count)
            scr_dialogue_debug_case_handle_fragment(argument[_index++]);
        
        exit;
    }
    
    if (scr_dialogue_fragment_is(arg0, "script"))
    {
        debug_print("evaluating script", arg0);
        dialogue_eval_script(arg0);
    }
    else if (!scr_dialogue_fragment_spec_check(arg0, "generic") && scr_dialogue_fragment_is(arg0, "text"))
    {
        debug_print("marking as read", arg0);
        scr_dialogue_complete(arg0, true);
    }
}

function scr_dialogue_debug_case_clear_environment()
{
}

function scr_dialogue_exists(arg0)
{
    return variable_struct_exists(global.__dialogue_flow_data, arg0);
}

enum UnknownEnum
{
    Value_0,
    Value_2 = 2,
    Value_4 = 4,
    Value_8 = 8,
    Value_32 = 32,
    Value_76 = 76
}
