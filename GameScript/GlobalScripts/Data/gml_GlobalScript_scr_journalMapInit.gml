function scr_journalMapInit()
{
    if (global.is_load_game)
    {
        global.journalDataMap = ds_map_find_value(global.saveDataMap, "journalDataMap");
    }
    else
    {
        global.journalDataMap = __dsDebuggerMapCreate();
        ds_map_add(global.journalDataMap, "diaryTask", -4);
        ds_map_add(global.journalDataMap, "diaryQuest", false);
        ds_map_add_list(global.journalDataMap, "questsList", __dsDebuggerListCreate());
        ds_map_add_list(global.journalDataMap, "contractsList", __dsDebuggerListCreate());
        ds_map_add_list(global.journalDataMap, "tasksCompletedList", __dsDebuggerListCreate());
        ds_map_add_list(global.journalDataMap, "tasksFailedList", __dsDebuggerListCreate());
        ds_map_add_map(global.saveDataMap, "journalDataMap", global.journalDataMap);
    }
}
