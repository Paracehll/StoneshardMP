function scr_caravanEventCheckTimePassed()
{
    if (ds_map_empty(global.caravan_event_active))
        exit;
    
    var _id = ds_map_find_value(global.caravan_event_active, "id");
    var _event_data = ds_map_find_value(global.caravan_events_database, _id);
    var _duration = ds_map_find_value(_event_data, "duration");
    
    if (_duration != -4)
    {
        var _timestamp = ds_map_find_value(global.caravan_event_active, "timestamp");
        var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
        
        if (_hoursPassed >= _duration)
            scr_caravanEventDelete();
    }
}
