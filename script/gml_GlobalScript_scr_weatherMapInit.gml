function scr_weatherMapInit()
{
    if (global.is_load_game)
    {
        global.weatherDataMap = ds_map_find_value(global.saveDataMap, "weatherDataMap");
    }
    else
    {
        global.weatherDataMap = __dsDebuggerMapCreate();
        ds_map_add(global.weatherDataMap, "active", false);
        ds_map_add(global.weatherDataMap, "progress", 0);
        ds_map_add(global.weatherDataMap, "thunderstorm", false);
        ds_map_add(global.weatherDataMap, "phase", 0);
        ds_map_add(global.weatherDataMap, "phaseProgress", 0);
        ds_map_add(global.weatherDataMap, "duration", 0);
        ds_map_add(global.weatherDataMap, "durationPhase", 0);
        ds_map_add(global.weatherDataMap, "currentDuration", 0);
        ds_map_add_map(global.saveDataMap, "weatherDataMap", global.weatherDataMap);
    }
}
