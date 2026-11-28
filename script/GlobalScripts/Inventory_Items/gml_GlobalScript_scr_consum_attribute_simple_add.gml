function scr_consum_attribute_simple_add(arg0, arg1, arg2 = false, arg3 = true)
{
    if (arg1 != 0)
    {
        if (!arg2)
            ds_map_add(data, arg0, arg1);
        
        if (arg3)
            ds_map_add(attributes_data, arg0, arg1);
    }
}

function scr_consum_add_damage(arg0, arg1)
{
    ds_map_add(data, arg0, arg1);
    var _current_damage = ds_map_find_value_ext(data, arg0, 0);
    ds_map_replace(data, "DMG", _current_damage + arg1);
    var _main_parametr_list = ds_map_find_value(data, "Main");
    ds_list_add(_main_parametr_list, arg0, arg1);
}

function scr_consum_change_damage(arg0, arg1)
{
    var _current_damage = 0;
    var _main_parametr_list = ds_map_find_value(data, "Main");
    var _index = ds_list_find_index(_main_parametr_list, arg0);
    var _data_damage = ds_map_find_value_ext(data, "DMG", 0);
    
    if (_index != -1)
        _current_damage = ds_list_find_value(_main_parametr_list, _index + 1);
    
    if (arg1 == 0)
    {
        ds_map_delete(data, arg0);
        
        if (_index != -1)
        {
            ds_list_delete(_main_parametr_list, _index + 1);
            ds_list_delete(_main_parametr_list, _index);
            ds_map_replace(data, "DMG", (_data_damage - _current_damage) + arg1);
        }
    }
    else
    {
        ds_map_replace(data, arg0, arg1);
        
        if (_index != -1)
        {
            ds_list_set(_main_parametr_list, _index + 1, arg1);
            ds_map_replace(data, "DMG", (_data_damage - _current_damage) + arg1);
        }
    }
}
