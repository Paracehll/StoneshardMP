function scr_characterStatsMapInit()
{
    if (global.is_load_game)
    {
        global.characterStatsDataMap = ds_map_find_value(global.saveDataMap, "characterStatsDataMap");
    }
    else
    {
        global.characterStatsDataMap = __dsDebuggerMapCreate();
        ds_map_add_map(global.saveDataMap, "characterStatsDataMap", global.characterStatsDataMap);
    }
}
