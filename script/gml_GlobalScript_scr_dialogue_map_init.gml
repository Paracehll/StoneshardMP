function scr_dialogue_map_validate_key(arg0)
{
    if (string_length(string_trim(arg0)) == 0)
        return "any";
    
    return arg0;
}

function scr_dialogue_map_process_tag(arg0)
{
    static __expression_store = {};
    
    arg0 = string_trim(arg0);
    
    if (string_length(arg0) == 0)
        arg0 = "any";
    
    if (variable_struct_exists(__expression_store, arg0))
        return variable_struct_get(__expression_store, arg0);
    
    if (variable_struct_exists(global.__text_tag_macros, arg0))
        arg0 = variable_struct_get(global.__text_tag_macros, arg0);
    
    var _expr = scr_tag_expr_parse(arg0);
    variable_struct_set(__expression_store, arg0, _expr);
    return _expr;
}

function scr_dialogue_map_init()
{
    var _timer = get_timer();
    global.npc_lines_map = __dsDebuggerMapCreate();
    var _text_position = 5 + global.language;
    array_foreach(global.npc_lines, method(
    {
        text_position: _text_position
    }, function(arg0)
    {
        var _can_skip_checks = false;
        var _key = arg0[0];
        var _sex_string = scr_dialogue_map_validate_key(arg0[1]);
        var _occupation_string = scr_dialogue_map_validate_key(arg0[2]);
        var _playertype_string = scr_dialogue_map_validate_key(arg0[3]);
        var _faction_string = scr_dialogue_map_validate_key(arg0[4]);
        var _settlement_string = scr_dialogue_map_validate_key(arg0[5]);
        var _sex_expr = scr_dialogue_map_process_tag(_sex_string);
        var _occupation_expr = scr_dialogue_map_process_tag(_occupation_string);
        var _playertype_expr = scr_dialogue_map_process_tag(_playertype_string);
        var _faction_expr = scr_dialogue_map_process_tag(_faction_string);
        var _settlement_expr = scr_dialogue_map_process_tag(_settlement_string);
        
        if (_sex_string == "any" && _occupation_string == "any" && _playertype_string == "any" && _faction_string == "any" && _settlement_string == "any")
            _can_skip_checks = true;
        
        var _line_struct = 
        {
            can_skip_checks: _can_skip_checks,
            key: _key,
            sex: _sex_expr,
            occupation: _occupation_expr,
            playertype: _playertype_expr,
            faction: _faction_expr,
            settlement: _settlement_expr,
            any_playertype: scr_dialogue_map_validate_key(_playertype_string) == "any",
            line_text: arg0[text_position]
        };
        var _lines_array = ds_map_find_value(global.npc_lines_map, _key);
        
        if (_lines_array == undefined)
        {
            _lines_array = [];
            ds_map_set(global.npc_lines_map, _key, _lines_array);
        }
        
        array_push(_lines_array, _line_struct);
    }), 0, array_length(global.npc_lines));
}

function scr_npc_dialogue_line_get_raw(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = UnknownEnum.Value_0)
{
    var _lines_map = global.npc_lines_map;
    var _lines_list = ds_map_find_value(_lines_map, arg0);
    
    if (_lines_list == undefined)
        return undefined;
    
    var _line_count = array_length(_lines_list);
    var _result_lines = [];
    var _player_name = scr_atr("nameKey");
    var _player_race = scr_atr("raceKey");
    var _sex_explicit = (arg6 & UnknownEnum.Value_1) != 0;
    var _occupation_explicit = (arg6 & UnknownEnum.Value_4) != 0;
    var _playertype_explicit = (arg6 & UnknownEnum.Value_16) != 0;
    var _faction_explicit = (arg6 & UnknownEnum.Value_2) != 0;
    var _settlement_explicit = (arg6 & UnknownEnum.Value_8) != 0;
    var _any_match = (arg6 & UnknownEnum.Value_64) != 0;
    
    if (is_string(_player_name))
        _player_name = string_lower(_player_name);
    
    if (is_string(_player_race))
        _player_race = string_lower(_player_race);
    
    if (is_string(arg4) && string_starts_with(arg4, "o_"))
        arg4 = string_delete(arg4, 1, 2);
    
    var i = _line_count - 1;
    
    while (i >= 0)
    {
        var _line_struct = _lines_list[i];
        var _sex_expr = _line_struct.sex;
        var _occupation_expr = _line_struct.occupation;
        var _playertype_expr = _line_struct.playertype;
        var _faction_expr = _line_struct.faction;
        var _settlement_expr = _line_struct.settlement;
        var _can_skip_checks = _line_struct.can_skip_checks;
        
        if (arg6 != 0)
            _can_skip_checks = false;
        
        var _sex_cond = _can_skip_checks || _sex_expr(arg1, _sex_explicit);
        var _settlement_cond = _can_skip_checks || _settlement_expr(arg2, _settlement_explicit);
        var _faction_cond = _can_skip_checks || _faction_expr(arg5, _faction_explicit);
        var _occupation_cond = _can_skip_checks || (_occupation_expr(arg3, _occupation_explicit) || (is_string(arg4) && _occupation_expr(arg4, _occupation_explicit)));
        var _playertype_cond = _can_skip_checks || ((is_string(_player_name) && _playertype_expr(_player_name, _playertype_explicit)) || (is_string(_player_race) && _playertype_expr(_player_race, _playertype_explicit)) || (!_playertype_explicit && _line_struct.any_playertype));
        var _result;
        
        if (_any_match)
        {
            if (!_sex_explicit)
                _sex_cond = false;
            
            if (!_occupation_explicit)
                _occupation_cond = false;
            
            if (!_playertype_explicit)
                _playertype_cond = false;
            
            if (!_faction_explicit)
                _faction_cond = false;
            
            if (!_settlement_explicit)
                _settlement_cond = false;
            
            _result = _sex_cond || _settlement_cond || _occupation_cond || _faction_cond || _playertype_cond;
        }
        else
        {
            _result = _sex_cond && _settlement_cond && _occupation_cond && _faction_cond && _playertype_cond;
        }
        
        if (_result)
            array_push(_result_lines, _line_struct.line_text);
        
        i--;
    }
    
    if (array_length(_result_lines) == 0)
    {
        if (arg6 != UnknownEnum.Value_0 && !(arg6 & UnknownEnum.Value_32))
            return scr_npc_dialogue_line_get_raw(arg0, arg1, arg2, arg3, arg4, arg5, UnknownEnum.Value_0);
        
        return undefined;
    }
    
    return _result_lines;
}

function scr_npc_dialogue_line_get(arg0, arg1 = false, arg2 = UnknownEnum.Value_0)
{
    if (!instance_exists(o_dialogue))
        return undefined;
    
    with (o_dialogue)
    {
        var _ctx = dialog_id;
        var _sex = _ctx.__sex;
        var _town = _ctx.__town;
        var _occupation = _ctx.__occupation;
        var _faction = _ctx.__faction_id;
        var _npc_name = _ctx.__npc_name;
        var _lines = scr_npc_dialogue_line_get_raw(arg0, _sex, _town, _occupation, _npc_name, _faction, arg2);
        
        if (is_array(_lines) && arg1)
        {
            var _count = array_length(_lines);
            
            if (_count > 0)
                return _lines[irandom(_count - 1)];
            
            return undefined;
        }
        
        return _lines;
    }
    
    return undefined;
}

function scr_npc_dialogue_name_tag(arg0)
{
    if (is_numeric(arg0))
    {
        var _object_name;
        
        if (instance_exists(arg0) && !object_exists(arg0))
            _object_name = object_get_name(arg0.object_index);
        else
            _object_name = object_get_name(arg0);
        
        if (string_starts_with(_object_name, "o_"))
            return string_delete(_object_name, 1, 2);
        
        return _object_name;
    }
    
    return "N/A";
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_4 = 4,
    Value_8 = 8,
    Value_16 = 16,
    Value_32 = 32,
    Value_64 = 64
}
