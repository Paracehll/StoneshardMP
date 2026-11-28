function scr_weapon_id(arg0, arg1 = "")
{
    if (arg1 == "")
        arg1 = ds_map_find_value(data, "idName");
    
    if (__is_undefined(arg1))
        return -4;
    
    var _weaponName = string_replace_all(string_replace_all(arg1, " ", ""), "'", "");
    var _sprite = __asset_get_index(arg0 + _weaponName);
    
    if (!sprite_exists(_sprite))
        _sprite = __asset_get_index(arg0 + string_lower(_weaponName));
    
    if (!sprite_exists(_sprite))
        _sprite = -4;
    
    return _sprite;
}
