function scr_containersLootMapInit()
{
    if (global.is_load_game)
    {
        global.containersLootDataMap = ds_map_find_value(global.saveDataMap, "containersLootDataMap");
    }
    else
    {
        global.containersLootDataMap = __dsDebuggerMapCreate();
        ds_map_add_map(global.saveDataMap, "containersLootDataMap", global.containersLootDataMap);
    }
}
