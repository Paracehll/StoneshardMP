var _timestamp = scr_globaltile_timestamp_get("ghoul_spawn");

if (_timestamp != -1)
{
    var _daysPassed = scr_timeGetPassed(_timestamp, 3);
    
    if (_daysPassed >= 1)
    {
        scr_globaltile_timestamp_delete("ghoul_spawn");
        _timestamp = -1;
    }
}

if (_timestamp == -1 && !(ds_map_find_value(global.timeDataMap, "hours") > 4 && ds_map_find_value(global.timeDataMap, "hours") < 21))
{
    with (o_ghoul_spawner)
    {
        event_user(0);
        instance_destroy();
    }
    
    scr_globaltile_timestamp_set("ghoul_spawn", scr_timeGetTimestamp());
}
else
{
    instance_destroy(o_ghoul_spawner);
}
