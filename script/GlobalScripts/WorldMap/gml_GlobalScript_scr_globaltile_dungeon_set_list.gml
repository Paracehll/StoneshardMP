function scr_globaltile_dungeon_set_list(arg0, arg1, arg2, arg3)
{
    if (variable_global_exists("__smh_scr_globaltile_dungeon_set_list"))
    {
        if (global.__smh_scr_globaltile_dungeon_set_list)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globaltile_dungeon_set_list", global.__sma);
            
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
        arg1 = __dsDebuggerListDestroy(arg1);
        exit;
    }
    
    var _dungeonMap = scr_globaltile_get("dungeon", arg2, arg3, -1, global.globaltile_lookup_save);
    
    if (_dungeonMap == -1)
    {
        _dungeonMap = __dsDebuggerMapCreate();
        scr_globaltile_set_map("dungeon", _dungeonMap, arg2, arg3);
    }
    
    var _listPrevious = ds_map_find_value(_dungeonMap, arg0);
    
    if (!__is_undefined(_listPrevious))
    {
        if (ds_map_is_list(_dungeonMap, arg0))
            _listPrevious = __dsDebuggerListDestroy(_listPrevious);
        
        ds_map_delete(_dungeonMap, arg0);
    }
    
    ds_map_add_list(_dungeonMap, arg0, arg1);
}
