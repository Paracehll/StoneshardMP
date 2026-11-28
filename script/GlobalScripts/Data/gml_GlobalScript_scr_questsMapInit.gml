function scr_questsMapInit()
{
    if (global.is_load_game)
    {
        global.questsDataMap = ds_map_find_value(global.saveDataMap, "questsDataMap");
    }
    else
    {
        global.questsDataMap = __dsDebuggerMapCreate();
        ds_map_add_map(global.saveDataMap, "questsDataMap", global.questsDataMap);
    }
}
