function scr_globalmapMapInit()
{
    if (global.is_load_game)
    {
        global.globalmapDataMap = ds_map_find_value(global.saveDataMap, "globalmapDataMap");
        global.globalmapLocationsDataMap = ds_map_find_value(global.globalmapDataMap, "locationsDataMap");
        global.globalmapFogString = ds_map_find_value(global.globalmapDataMap, "fogString");
        global.globalmapPaperString = ds_map_find_value(global.globalmapDataMap, "paperString");
        global.globalmapMountainsList = ds_map_find_value(global.globalmapDataMap, "mountainsList");
        global.globalmapUserMarksList = ds_map_find_value(global.globalmapDataMap, "userMarksList");
        global.globalmapRandomSequenceList = ds_map_find_value(global.globalmapDataMap, "randomSequenceList");
    }
    else
    {
        global.globalmapDataMap = __dsDebuggerMapCreate();
        global.globalmapLocationsDataMap = __dsDebuggerMapCreate();
        global.globalmapFogString = "N/A";
        global.globalmapPaperString = "N/A";
        global.globalmapMountainsList = __dsDebuggerListCreate();
        global.globalmapUserMarksList = __dsDebuggerListCreate();
        global.globalmapRandomSequenceList = __dsDebuggerListCreate();
        ds_map_add_map(global.globalmapDataMap, "locationsDataMap", global.globalmapLocationsDataMap);
        ds_map_add(global.globalmapDataMap, "fogString", global.globalmapFogString);
        ds_map_add(global.globalmapDataMap, "paperString", global.globalmapPaperString);
        ds_map_add_list(global.globalmapDataMap, "mountainsList", global.globalmapMountainsList);
        ds_map_add_list(global.globalmapDataMap, "userMarksList", global.globalmapUserMarksList);
        ds_map_add_list(global.globalmapDataMap, "randomSequenceList", global.globalmapRandomSequenceList);
        ds_map_add_map(global.saveDataMap, "globalmapDataMap", global.globalmapDataMap);
    }
}
