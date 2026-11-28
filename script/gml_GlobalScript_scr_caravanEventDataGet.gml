function scr_caravanEventDataGet(arg0, arg1 = -4)
{
    if (0 || global.playerGridX == -4)
        return undefined;
    
    if (arg1 == -4)
    {
        if (ds_map_empty(global.caravan_event_active))
            return undefined;
        
        arg1 = ds_map_find_value(global.caravan_event_active, "id");
    }
    else
    {
        assert(is_string(arg1));
    }
    
    if (arg0 == "id")
        return arg1;
    
    var _event_data = ds_map_find_value(global.caravan_events_database, arg1);
    
    if (is_numeric(_event_data) && ds_exists(_event_data, ds_type_map))
        return ds_map_find_value(_event_data, arg0);
    
    return undefined;
}
