function scr_globaltile_set(arg0, arg1, arg2, arg3, arg4)
{
    if (variable_global_exists("__smh_scr_globaltile_set"))
    {
        if (global.__smh_scr_globaltile_set)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globaltile_set", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = global.playerGridX;
    
    if (arg3 == undefined)
        arg3 = global.playerGridY;
    
    if (arg4 == undefined)
        arg4 = 0;
    
    if (0 || global.playerGridX == -4)
        exit;
    
    var _tileMap = scr_globaltile_get_tile(arg2, arg3, arg4, true);
    
    if (_tileMap != -1)
        ds_map_set(_tileMap, arg0, arg1);
}
