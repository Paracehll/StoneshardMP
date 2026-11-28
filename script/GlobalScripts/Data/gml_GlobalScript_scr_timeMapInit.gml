function scr_timeMapInit()
{
    if (global.is_load_game)
    {
        global.timeDataMap = ds_map_find_value(global.saveDataMap, "timeDataMap");
    }
    else
    {
        global.timeDataMap = __dsDebuggerMapCreate();
        ds_map_add(global.timeDataMap, "seconds", 0);
        ds_map_add(global.timeDataMap, "minutes", 0);
        ds_map_add(global.timeDataMap, "hours", 0);
        ds_map_add(global.timeDataMap, "days", 0);
        ds_map_add(global.timeDataMap, "months", 0);
        scr_timeSet(0, 0, 10);
        ds_map_add_map(global.saveDataMap, "timeDataMap", global.timeDataMap);
    }
}
