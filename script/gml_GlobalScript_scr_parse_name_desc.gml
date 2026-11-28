function scr_parse_name_desc()
{
    var _contract = argument[0];
    var _descKey, _descMacros;
    
    if (argument_count > 1)
    {
        _descKey = argument[1];
        _descMacros = 3;
    }
    else
    {
        _descKey = "contract_id";
        _descMacros = 2;
    }
    
    var _str = scr_contract_find_text(ds_map_find_value(_contract, _descKey), _descMacros);
    _str = scr_contract_parse_desc_replace_variables(_contract, _str);
    return _str;
}

function scr_contract_parse_desc_line(arg0)
{
    static __parse_name = function(arg0)
    {
        var _parts = string_split(arg0, "_", true, infinity);
        var _count = array_length(_parts);
        var _contract_name_parts = array_create(_count - 1, undefined);
        var _prefix = undefined;
        
        for (var i = 0; i < _count; i++)
        {
            var _element = _parts[i];
            var _length = string_length(_element);
            var _first_letter = string_char_at(_element, 1);
            var _rest = string_copy(_element, 2, _length);
            var _slice = string_upper(_first_letter) + _rest;
            
            if (i == 0)
                _prefix = _slice;
            else
                _contract_name_parts[i - 1] = _slice;
        }
        
        return [_prefix, string_join_ext("", _contract_name_parts)];
    };
    
    var _flag = UnknownEnum.Value_4;
    var _contract_id = ds_map_find_value(arg0, "contract_id");
    var _parts = __parse_name(_contract_id);
    var _line_key_1 = "contractDesc" + _parts[0] + _parts[1];
    var _line_key_2 = "contractDesc" + _parts[1];
    var _line_key_3 = string(_contract_id);
    var _str = scr_npc_dialogue_line_get(_line_key_1, true, _flag);
    
    if (__is_undefined(_str))
    {
        _str = scr_npc_dialogue_line_get(_line_key_2, true, _flag);
        
        if (__is_undefined(_str))
        {
            _str = scr_npc_dialogue_line_get(_line_key_3, true, _flag);
            
            if (__is_undefined(_str))
                _str = "N/A (" + string(_contract_id) + ")";
        }
    }
    
    return scr_contract_parse_desc_replace_variables(arg0, _str);
}

function scr_contract_parse_desc_replace_variables(arg0, arg1)
{
    var _npc_name = ds_map_find_value(arg0, "NPC_Name");
    var _boss_name = scr_contract_get_dungeon_info(arg0, "Boss_Name");
    var _dungeon_name = scr_contract_get_dungeon_info(arg0);
    var _village_index = ds_map_find_value(arg0, "Village_Name_Index");
    var _village_name = ds_list_find_value(global.contracts_village, _village_index);
    
    if (is_real(_npc_name))
    {
        var _npc_name_list = ds_map_find_value(arg0, "NPC_Name_List");
        
        if (_npc_name_list == "constant")
            _npc_name = ds_list_find_value(global.npc_constant_name, ds_map_find_value(arg0, "NPC_Name"));
        else
            _npc_name = ds_list_find_value(global.npc_names_save, ds_map_find_value(arg0, "NPC_Name"));
    }
    
    if (is_string(_npc_name) && string_length(_npc_name))
        arg1 = string_replace_all(arg1, "%hostage_name%", _npc_name);
    
    if (is_string(_dungeon_name))
        arg1 = string_replace_all(arg1, "%dungeon_name%", _dungeon_name);
    
    if (is_string(_village_name))
        arg1 = string_replace_all(arg1, "%village_name%", _village_name);
    
    if (is_string(_boss_name) && string_length(_boss_name))
        arg1 = string_replace_all(arg1, "%boss_name%", _boss_name);
    
    return arg1;
}

enum UnknownEnum
{
    Value_4 = 4
}
