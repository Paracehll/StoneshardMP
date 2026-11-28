function scr_inv_damage_parse(arg0)
{
    var _dmg = string_to_real(scr_weapon_array_get(arg0));
    var _main_parametr_list = ds_map_find_value(data, "Main");
    var _listIndex = ds_list_find_index(_main_parametr_list, arg0);
    
    if (_listIndex >= 0)
    {
        ds_list_delete(_main_parametr_list, _listIndex + 1);
        ds_list_delete(_main_parametr_list, _listIndex);
        ds_map_delete(data, arg0);
    }
    
    if (_dmg > 0)
    {
        if (_dmg > max_dmg)
        {
            ds_map_replace(data, "DamageType", arg0);
            max_dmg = _dmg;
        }
        
        ds_list_add(_main_parametr_list, arg0, ceil(_dmg));
        ds_map_replace(data, arg0, ceil(_dmg));
    }
}
