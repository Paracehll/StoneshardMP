function scr_dungeonSpawnsGroup(arg0, arg1, arg2 = "", arg3 = "")
{
    var _spawnsList = global.dungeon_spawn_list;
    var _spawnsListSize = ds_list_size(_spawnsList);
    var _tempArray = [];
    arg0 = string(arg0);
    
    if (arg3 == "")
    {
        arg3 = "Normal";
        
        if (scr_chance_value(20))
            arg3 = "Advanced";
        
        if (scr_chance_value(5))
            arg3 = "Special";
    }
    
    for (var _i = 0; _i < _spawnsListSize; _i++)
    {
        var _spawnMap = ds_list_find_value(_spawnsList, _i);
        
        if (ds_list_find_index(ds_map_find_value(_spawnMap, "tierList"), arg0) != -1)
        {
            if (ds_list_find_index(ds_map_find_value(_spawnMap, "dungeonTypeList"), arg2) != -1 || ds_list_find_index(ds_map_find_value(_spawnMap, "dungeonTypeList"), "Any") != -1)
            {
                if (ds_list_find_index(ds_map_find_value(_spawnMap, "factionList"), arg1) != -1)
                {
                    if (ds_map_find_value(_spawnMap, "template") == arg3)
                        array_push(_tempArray, _spawnMap);
                }
            }
        }
    }
    
    __show_debug_message("__TEMPLATE CHOOSE__");
    __show_debug_message(arg3);
    __show_debug_message("______________");
    _tempArray = array_shuffle(_tempArray);
    
    if (array_length(_tempArray))
        return _tempArray[0];
    else
        return -4;
}
