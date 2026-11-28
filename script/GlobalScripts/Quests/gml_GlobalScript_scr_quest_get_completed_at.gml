function scr_quest_get_completed_at(arg0)
{
    var _map = scr_quest_get(arg0);
    
    if (!__is_undefined(_map) && is_numeric(ds_map_find_value(_map, "CompletedAtTimestamp")))
        return ds_map_find_value(_map, "CompletedAtTimestamp");
    
    return -4;
}
