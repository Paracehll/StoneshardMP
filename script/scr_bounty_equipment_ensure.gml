function scr_bounty_equipment_ensure()
{
    var _item = argument[0];
    
    if (!instance_exists(_item) || !variable_instance_exists(_item, "data") || !is_numeric(_item.data) || !ds_exists(_item.data, ds_type_map))
        return false;
    
    var _is_new = argument_count > 1;
    var _marked = ds_map_find_value_ext(_item.data, "bounty_equipment", false);
    
    if (!_marked && !_is_new)
        return false;
    
    var _tier = _is_new ? clamp(round(argument[1]), 1, 5) : clamp(round(ds_map_find_value_ext(_item.data, "bounty_equipment_tier", 1)), 1, 5);
    var _bonus = (_tier - 1) * 0.125;
    var _base_name = ds_map_find_value_ext(_item.data, "bounty_equipment_base_name", "");
    
    if (_base_name == "")
        _base_name = ds_map_find_value_ext(_item.data, "Name", "");
    
    if (_base_name == "")
        _base_name = variable_instance_get_ext(_item, "name", "");
    
    if (_base_name == "")
        _base_name = ds_map_find_value_ext(_item.data, "idName", "Bounty Equipment");
    
    if (string_pos("赏金 ", _base_name) == 1)
        _base_name = string_delete(_base_name, 1, 3);
    
    if (string_pos("Bounty ", _base_name) == 1)
        _base_name = string_delete(_base_name, 1, 7);
    
    var _display_name = ((global.language == 3) ? "赏金 " : "Bounty ") + _base_name;
    ds_map_set(_item.data, "bounty_equipment", true);
    ds_map_set(_item.data, "bounty_equipment_tier", _tier);
    ds_map_set(_item.data, "bounty_equipment_bonus", _bonus);
    ds_map_set(_item.data, "bounty_equipment_base_name", _base_name);
    ds_map_set(_item.data, "Colour", make_colour_rgb(229, 193, 85));
    ds_map_set(_item.data, "identified", true);
    
    for (var _i = 0; _i < 10; _i++)
    {
        var _char_key = "Char" + string(_i);
        
        if (ds_map_exists(_item.data, _char_key))
            ds_map_delete(_item.data, _char_key);
    }
    
    with (_item)
    {
        name = _display_name;
        ds_map_set(data, "Name", _display_name);
        additional_category = "BountyEquipment";
        
        if (global.language == 3)
            mid_text = "~y~赏金点数获取~/~ +" + string(_bonus * 100) + "%" + "\n" + "不可附魔，不可出售；多件装备只取最高加成。";
        else
            mid_text = "~y~Bounty point gain~/~ +" + string(_bonus * 100) + "%" + "\n" + "Cannot be enchanted or sold; only the highest bonus applies.";
    }
    
    return true;
}
