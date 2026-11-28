function scr_loot_name(arg0)
{
    var _name = "N/A";
    
    with (arg0)
    {
        if (object_is_ancestor(object_index, o_abstractGrow))
            return name;
        
        var _identified = ds_map_find_value(data, "identified");
        
        if (_identified)
        {
            _name = ds_map_find_value_ext(data, "Name", "N/A");
        }
        else if (object_index == o_weapon_loot || object_index == o_inv_slot)
        {
            var _weaponType = ds_map_find_value_ext(global.weapon_type, type, "N/A");
            
            if (global.language == 5 || global.language == 6 || global.language == 8)
                _name = _weaponType + scr_actionsLogGetSpace() + scr_string_get_part(ds_list_find_value(global.other_hover, 14), 1);
            else
                _name = scr_string_get_part(ds_list_find_value(global.other_hover, 14), 1) + scr_actionsLogGetSpace() + _weaponType;
        }
        else if (object_index == o_loot_bottle || object_index == o_inv_bottle)
        {
            _name = ds_list_find_value(global.other_hover, 12);
        }
    }
    
    return _name;
}
