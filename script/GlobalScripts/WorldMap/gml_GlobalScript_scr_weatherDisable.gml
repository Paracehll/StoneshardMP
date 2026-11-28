function scr_weatherDisable()
{
    if (ds_map_find_value(global.weatherDataMap, "active"))
    {
        var _durationHours = ds_map_find_value(global.weatherDataMap, "duration") / 60;
        var _smokeChance = 10 + _durationHours;
        
        if (scr_chance_value(_smokeChance))
        {
            ds_map_set(global.smokeDataMap, "active", true);
            ds_map_set(global.smokeDataMap, "currentDuration", 0);
            ds_map_set(global.smokeDataMap, "duration", floor(_durationHours / 3));
        }
        
        ds_map_set(global.weatherDataMap, "active", false);
        ds_map_set(global.weatherDataMap, "progress", 0);
        ds_map_set(global.weatherDataMap, "thunderstorm", false);
        ds_map_set(global.weatherDataMap, "phase", 0);
        ds_map_set(global.weatherDataMap, "phaseProgress", 0);
        ds_map_set(global.weatherDataMap, "duration", 0);
        ds_map_set(global.weatherDataMap, "durationPhase", 0);
        ds_map_set(global.weatherDataMap, "currentDuration", 0);
    }
}
