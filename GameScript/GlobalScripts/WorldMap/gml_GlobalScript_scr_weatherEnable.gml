function scr_weatherEnable()
{
    if (!ds_map_find_value(global.weatherDataMap, "active"))
    {
        var _duration = irandom_range(6, 24);
        
        if (_duration > 18)
            ds_map_set(global.weatherDataMap, "thunderstorm", true);
        
        ds_map_set(global.weatherDataMap, "active", true);
        ds_map_set(global.weatherDataMap, "progress", 0);
        ds_map_set(global.weatherDataMap, "durationPhase", floor(_duration / 3) * 60);
        ds_map_set(global.weatherDataMap, "duration", ds_map_find_value(global.weatherDataMap, "durationPhase") * 3);
        scr_smokeDisable();
    }
}
