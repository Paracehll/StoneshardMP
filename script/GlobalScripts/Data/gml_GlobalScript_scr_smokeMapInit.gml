function scr_smokeMapInit()
{
    if (global.is_load_game)
    {
        global.smokeDataMap = ds_map_find_value(global.saveDataMap, "smokeDataMap");
    }
    else
    {
        global.smokeDataMap = __dsDebuggerMapCreate();
        ds_map_add(global.smokeDataMap, "active", false);
        ds_map_add(global.smokeDataMap, "duration", 0);
        ds_map_add(global.smokeDataMap, "currentDuration", 0);
        ds_map_add_map(global.saveDataMap, "smokeDataMap", global.smokeDataMap);
    }
}
