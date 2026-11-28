function scr_surfaceSpawnsDoc()
{
    global.surface_spawn_list = __dsDebuggerListCreate();
    var _surfaceSpawnsArray = scr_tableLoad(table_surface_spawn);
    var _surfaceSpawnsArrayLength = array_length(_surfaceSpawnsArray);
    
    for (var _i = 1; _i < _surfaceSpawnsArrayLength; _i++)
    {
        var _surfaceSpawnArray = _surfaceSpawnsArray[_i];
        var _surfaceSpawnMap = __dsDebuggerMapCreate();
        var _enemiesList = __dsDebuggerListCreate();
        var _tierArray = string_split_custom(_surfaceSpawnArray[1], ", ");
        var _tierArrayLength = array_length(_tierArray);
        var _biomesArray = string_split_custom(_surfaceSpawnArray[2], ", ");
        var _biomesArrayLength = array_length(_biomesArray);
        ds_map_set(_surfaceSpawnMap, "slot", _surfaceSpawnArray[0]);
        ds_map_set(_surfaceSpawnMap, "faction", _surfaceSpawnArray[3]);
        ds_map_set(_surfaceSpawnMap, "chance", string_to_real(_surfaceSpawnArray[4]));
        var _tierList = __dsDebuggerListCreate();
        
        for (var _j = 0; _j < _tierArrayLength; _j++)
            ds_list_add(_tierList, _tierArray[_j]);
        
        ds_map_add_list(_surfaceSpawnMap, "tierList", _tierList);
        var _biomesList = __dsDebuggerListCreate();
        
        for (var _j = 0; _j < _biomesArrayLength; _j++)
            ds_list_add(_biomesList, _biomesArray[_j]);
        
        ds_map_add_list(_surfaceSpawnMap, "biomesList", _biomesList);
        
        for (var _j = 5; _j <= 10; _j++)
        {
            var _enemyStringArray = _surfaceSpawnArray[_j];
            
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
        
        ds_map_add_list(_surfaceSpawnMap, "enemiesList", _enemiesList);
        ds_list_add(global.surface_spawn_list, _surfaceSpawnMap);
        ds_list_mark_as_map(global.surface_spawn_list, ds_list_size(global.surface_spawn_list) - 1);
    }
}
