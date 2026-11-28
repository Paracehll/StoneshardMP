function scr_locationGetTimeRespawnGrow(arg0, arg1)
{
    var _tileType = scr_globaltile_get("Type", arg0, arg1, "N/A");
    var _time = -1;
    
    if (_tileType != "N/A")
    {
        var _spawnerSettingsMap = scr_globaltile_get("SpawnerSettings", arg0, arg1, -1);
        var _wilderness = (_spawnerSettingsMap == -1) ? 0 : ds_map_find_value(_spawnerSettingsMap, "Wilderness");
        _time = ceil(10 * (2 - (_wilderness / 100))) * 24;
    }
    
    return _time;
}
