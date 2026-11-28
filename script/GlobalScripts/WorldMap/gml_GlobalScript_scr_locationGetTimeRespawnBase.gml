function scr_locationGetTimeRespawnBase(arg0, arg1)
{
    var _tileType = scr_globaltile_get("Type", arg0, arg1, "N/A");
    var _time = -1;
    
    if (_tileType != "N/A")
    {
        var _spawnerSettingsMap = scr_globaltile_get("SpawnerSettings", arg0, arg1, -1);
        var _wilderness = (_spawnerSettingsMap == -1) ? 0 : ds_map_find_value(_spawnerSettingsMap, "Wilderness");
        
        switch (_tileType)
        {
            case "Settlement":
                _time = 3;
                break;
            
            case "RandomEncounter":
                _time = ceil(7 * (2 - (_wilderness / 100))) * 24;
                break;
            
            case "PointOfInterest":
                if (scr_globaltile_get("Subtype", arg0, arg1, "N/A") == "Location")
                    _time = ceil(4 * (2 - (_wilderness / 100))) * 24;
                else
                    _time = ceil(14 * (2 - (_wilderness / 100))) * 24;
                
                break;
            
            case "Wild":
                if (scr_caravanPositionGetX() == arg0 && scr_caravanPositionGetY() == arg1)
                    _time = 3;
                else
                    _time = ceil(7 * (2 - (_wilderness / 100))) * 24;
                
                break;
        }
    }
    
    return _time;
}
