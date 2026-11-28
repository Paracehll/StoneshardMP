function scr_skillsMapInit()
{
    if (global.is_load_game)
    {
        global.skillsAllDataList = ds_map_find_value(ds_map_find_value(global.saveDataMap, "skillsDataMap"), "skillsAllDataList");
        global.skillsPanelDataList = ds_map_find_value(ds_map_find_value(global.saveDataMap, "skillsDataMap"), "skillsPanelDataList");
    }
    else
    {
        var _skillsDataMap = __dsDebuggerMapCreate();
        global.skillsAllDataList = __dsDebuggerListCreate();
        global.skillsPanelDataList = __dsDebuggerListCreate();
        
        for (var _i = 0; _i < 5; _i++)
        {
            var _skillsList = __dsDebuggerListCreate();
            
            repeat (10)
                ds_list_add(_skillsList, -4);
            
            ds_list_add(global.skillsPanelDataList, _skillsList);
            ds_list_mark_as_list(global.skillsPanelDataList, _i);
        }
        
        ds_map_add_list(_skillsDataMap, "skillsAllDataList", global.skillsAllDataList);
        ds_map_add_list(_skillsDataMap, "skillsPanelDataList", global.skillsPanelDataList);
        ds_map_add_map(global.saveDataMap, "skillsDataMap", _skillsDataMap);
    }
}
