function scr_globaltile_dungeon_set_map(arg0, arg1, arg2, arg3)
{
    if (variable_global_exists("__smh_scr_globaltile_dungeon_set_map"))
    {
        if (global.__smh_scr_globaltile_dungeon_set_map)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globaltile_dungeon_set_map", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = global.playerGridX;
    
    if (arg3 == undefined)
        arg3 = global.playerGridY;
    
    if (0 || global.playerGridX == -4)
    {
        arg1 = __dsDebuggerMapDestroy(arg1);
        exit;
    }
    
    var _dungeonMap = scr_globaltile_get("dungeon", arg2, arg3, -1, global.globaltile_lookup_save);
    
    if (_dungeonMap == -1)
    {
        _dungeonMap = __dsDebuggerMapCreate();
        scr_globaltile_set_map("dungeon", _dungeonMap, arg2, arg3);
    }
    
    var _mapPrevious = ds_map_find_value(_dungeonMap, arg0);
    
    if (!__is_undefined(_mapPrevious))
    {
        if (ds_map_is_map(_dungeonMap, arg0))
            _mapPrevious = __dsDebuggerMapDestroy(_mapPrevious);
        
        ds_map_delete(_dungeonMap, arg0);
    }
    
    ds_map_add_map(_dungeonMap, arg0, arg1);
}
