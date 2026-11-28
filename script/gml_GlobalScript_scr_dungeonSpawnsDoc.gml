function scr_dungeonSpawnsDoc()
{
    global.dungeon_spawn_list = __dsDebuggerListCreate();
    var _dungeonSpawnsArray = scr_tableLoad(table_dungeons_spawn);
    var _dungeonSpawnsArrayLength = array_length(_dungeonSpawnsArray);
    
    for (var _i = 1; _i < _dungeonSpawnsArrayLength; _i++)
    {
        var _dungeonSpawnArray = _dungeonSpawnsArray[_i];
        var _dungeonSpawnMap = __dsDebuggerMapCreate();
        var _enemiesList = __dsDebuggerListCreate();
        var _tierStringArray = _dungeonSpawnArray[2];
        var _factionStringArray = _dungeonSpawnArray[3];
        var _dungeonStringArray = _dungeonSpawnArray[4];
        _tierStringArray = string_replace_all(_tierStringArray, " ", "");
        _factionStringArray = string_replace_all(_factionStringArray, " ", "");
        _dungeonStringArray = string_replace_all(_dungeonStringArray, " ", "");
        stringListParce(string_split_custom(_tierStringArray, ","), _dungeonSpawnMap, "tierList");
        stringListParce(string_split_custom(_factionStringArray, ","), _dungeonSpawnMap, "factionList");
        stringListParce(string_split_custom(_dungeonStringArray, ","), _dungeonSpawnMap, "dungeonTypeList");
        ds_map_set(_dungeonSpawnMap, "template", _dungeonSpawnArray[1]);
        
        for (var _j = 5; _j <= 10; _j++)
        {
            var _enemyStringArray = _dungeonSpawnArray[_j];
            
            if (_enemyStringArray != "")
            {
                var _enemyArray = string_split_custom(_enemyStringArray, ", ");
                var _enemyArrayLength = array_length(_enemyArray);
                var _enemyList = __dsDebuggerListCreate();
                
                for (var _k = 0; _k < _enemyArrayLength; _k++)
                    ds_list_add(_enemyList, _enemyArray[_k]);
                
                ds_list_add(_enemiesList, _enemyList);
                ds_list_mark_as_list(_enemiesList, ds_list_size(_enemiesList) - 1);
            }
        }
        
        ds_map_add_list(_dungeonSpawnMap, "enemiesList", _enemiesList);
        ds_list_add(global.dungeon_spawn_list, _dungeonSpawnMap);
        ds_list_mark_as_map(global.dungeon_spawn_list, ds_list_size(global.dungeon_spawn_list) - 1);
    }
}

function stringListParce(arg0, arg1, arg2)
{
    var _array = arg0;
    var _arrayLength = array_length(_array);
    var _list = __dsDebuggerListCreate();
    
    for (var _j = 0; _j < _arrayLength; _j++)
        ds_list_add(_list, _array[_j]);
    
    ds_map_add_list(arg1, arg2, _list);
}
