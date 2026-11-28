function scr_quest_get_complete(arg0)
{
    var _map = scr_quest_get(arg0);
    
    if (__is_undefined(_map))
        return false;
    
    return ds_map_find_value(_map, "isComplete") != 0;
}
