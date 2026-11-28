function scr_locationTriggerEnter(arg0, arg1)
{
    if (arg0 == -1 && arg1 == -1)
        exit;
    
    var _locationTag = scr_locationGenerateTag(arg0, arg1);
    var _baseRespawnTimestamp = scr_globaltile_timestamp_get("baseRespawn", arg0, arg1);
    var _baseRespawnTime = scr_locationGetTimeRespawnBase(arg0, arg1);
    
    if (_baseRespawnTimestamp != -1 && _baseRespawnTime != -1)
    {
        if (scr_timeGetPassed(_baseRespawnTimestamp, 2) >= _baseRespawnTime)
        {
            scr_locationTriggerRespawnBase(arg0, arg1);
            scr_globaltile_timestamp_delete("baseRespawn", arg0, arg1);
        }
    }
    
    var _growRespawnTimestamp = scr_globaltile_timestamp_get("growRespawn", arg0, arg1);
    var _growRespawnTime = scr_locationGetTimeRespawnGrow(arg0, arg1);
    
    if (_growRespawnTimestamp != -1 && _growRespawnTime != -1)
    {
        if (scr_timeGetPassed(_growRespawnTimestamp, 2) >= _growRespawnTime)
        {
            scr_locationTriggerRespawnGrow(arg0, arg1);
            scr_globaltile_timestamp_delete("growRespawn", arg0, arg1);
        }
    }
    
    var _containersRespawnTimestamp = scr_globaltile_timestamp_get("containersCrimeRespawn", arg0, arg1);
    var _containersRespawnTime = scr_locationGetTimeRespawnContainersCrime(arg0, arg1);
    
    if (_containersRespawnTimestamp != -1 && _containersRespawnTime != -1)
    {
        if (scr_timeGetPassed(_containersRespawnTimestamp, 2) >= _containersRespawnTime)
        {
            scr_locationTriggerRespawnContainers(arg0, arg1);
            scr_globaltile_timestamp_delete("containersCrimeRespawn", arg0, arg1);
        }
    }
    
    if (scr_globaltile_get_room(arg0, arg1) == 232)
        scr_globaltile_set("RandomTraderIndex", (ds_map_find_value(global.timeDataMap, "days") div 2) % 4, arg0, arg1);
}
