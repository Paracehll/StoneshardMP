function scr_scrollsListInit()
{
    if (global.is_load_game)
    {
        global.scrollsDataList = ds_map_find_value(global.saveDataMap, "scrollsDataList");
    }
    else
    {
        global.scrollsDataList = __dsDebuggerListCreate();
        var _scrollsNumber = sprite_get_number(s_inv_scroll);
        
        for (var _i = 0; _i < _scrollsNumber; _i++)
            ds_list_add(global.scrollsDataList, _i);
        
        repeat (3)
            ds_list_shuffle(global.scrollsDataList);
        
        ds_map_add_list(global.saveDataMap, "scrollsDataList", global.scrollsDataList);
    }
}
