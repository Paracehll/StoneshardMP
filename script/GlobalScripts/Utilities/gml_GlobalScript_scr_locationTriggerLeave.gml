function scr_locationTriggerLeave(arg0, arg1)
{
    if (arg0 == -1 && arg1 == -1)
        exit;
    
    var _timestamp = scr_timeGetTimestamp();
    
    if (scr_globaltile_timestamp_get("baseRespawn", arg0, arg1) == -1)
        scr_globaltile_timestamp_set("baseRespawn", _timestamp, arg0, arg1);
    
    if (scr_globaltile_timestamp_get("growRespawn", arg0, arg1) == -1)
        scr_globaltile_timestamp_set("growRespawn", _timestamp, arg0, arg1);
    
    if (scr_globaltile_timestamp_get("containersCrimeRespawn", arg0, arg1) == -1)
        scr_globaltile_timestamp_set("containersCrimeRespawn", _timestamp, arg0, arg1);
    
    if (scr_globaltile_dungeon_get("dungeon_type", arg0, arg1) == "Cave")
    {
        var _timestamp_floor = scr_globaltile_timestamp_get(scr_locationRoomGenerateTagDungeon(1), arg0, arg1);
        
        if (_timestamp_floor != -1)
        {
            if (!scr_globaltile_dungeon_get("dungeon_is_reseting", arg0, arg1))
                scr_dungeon_reset_time(arg0, arg1);
        }
    }
}
