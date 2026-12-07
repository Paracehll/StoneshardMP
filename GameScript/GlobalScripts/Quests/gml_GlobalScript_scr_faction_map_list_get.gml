function scr_faction_map_list_get(arg0)
{
    if (global.faction_map == -4)
        return -4;
    
    if (ds_map_exists(global.faction_map, arg0))
        return ds_map_find_value(global.faction_map, arg0);
    
    return -4;
}
