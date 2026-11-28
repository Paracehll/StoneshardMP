function scr_caravanEventExists(arg0 = undefined)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    if (ds_map_empty(global.caravan_event_active))
        return false;
    
    if (is_string(arg0))
    {
        if (ds_map_find_value(global.caravan_event_active, "id") != arg0)
            return false;
    }
    
    return true;
}

function scr_caravanEventPostponedExists(arg0)
{
    if (ds_map_empty(global.caravan_event_postponed))
        return false;
    
    if (is_string(arg0))
    {
        if (ds_map_find_value(global.caravan_event_postponed, "id") != arg0)
            return false;
    }
    
    return true;
}
