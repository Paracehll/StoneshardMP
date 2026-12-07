function scr_fogsMapInit()
{
    if (global.is_load_game)
    {
        global.locationsFogDataMap = ds_map_find_value(global.saveDataMap, "locationsFogDataMap");
    }
    else
    {
        global.locationsFogDataMap = __dsDebuggerMapCreate();
        ds_map_add_map(global.saveDataMap, "locationsFogDataMap", global.locationsFogDataMap);
    }
}
