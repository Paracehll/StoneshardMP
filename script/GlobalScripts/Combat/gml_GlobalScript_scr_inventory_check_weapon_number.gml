function scr_inventory_check_weapon_number(arg0)
{
    if (!__is_undefined(ds_map_find_value(global.weapons_stat, arg0)))
        return true;
    
    return -4;
}
