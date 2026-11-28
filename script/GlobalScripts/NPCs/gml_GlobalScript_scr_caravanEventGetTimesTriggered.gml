function scr_caravanEventGetTimesTriggered(arg0)
{
    if (is_numeric(ds_map_find_value(global.caravan_events_database, arg0)))
    {
        var _key = "caravan_event_" + string(arg0) + "_trigger_count";
        var _count = ds_map_find_value(global.characterDataMap, _key);
        return _count ?? 0;
    }
    
    return 0;
}

function scr_caravanEventIncrementTimesTriggered(arg0)
{
    if (!is_numeric(ds_map_find_value(global.caravan_events_database, arg0)))
        exit;
    
    var _key = "caravan_event_" + string(arg0) + "_trigger_count";
    var _count = ds_map_find_value(global.characterDataMap, _key);
    
    if (is_numeric(_count))
        ds_map_set(global.characterDataMap, _key, _count + 1);
    else
        ds_map_set(global.characterDataMap, _key, 1);
}
