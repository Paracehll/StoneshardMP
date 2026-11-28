function scr_globaltile_location_replace(arg0, arg1, arg2, arg3, arg4, arg5)
{
    if (variable_global_exists("__smh_scr_globaltile_location_replace"))
    {
        if (global.__smh_scr_globaltile_location_replace)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_globaltile_location_replace", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg4 == undefined)
        arg4 = global.playerGridX;
    
    if (arg5 == undefined)
        arg5 = global.playerGridY;
    
    if (0 || global.playerGridX == -4)
        exit;
    
    var _typeTemp = scr_globaltile_get("Type", arg4, arg5, "N/A", global.globaltile_lookup_temp);
    var _subtypeTemp = scr_globaltile_get("Subtype", arg4, arg5, "N/A", global.globaltile_lookup_temp);
    var _classTemp = scr_globaltile_get("Class", arg4, arg5, "N/A", global.globaltile_lookup_temp);
    var _nameTemp = scr_globaltile_get("Location", arg4, arg5, "N/A", global.globaltile_lookup_temp);
    
    if (arg0 != _typeTemp || arg1 != _subtypeTemp || arg2 != _classTemp || arg3 != _nameTemp)
    {
        scr_globaltile_set("Type", arg0, arg4, arg5);
        scr_globaltile_set("Subtype", arg1, arg4, arg5);
        scr_globaltile_set("Class", arg2, arg4, arg5);
        scr_globaltile_set("Location", arg3, arg4, arg5);
    }
    else
    {
        scr_globaltile_delete("Type", arg4, arg5);
        scr_globaltile_delete("Subtype", arg4, arg5);
        scr_globaltile_delete("Class", arg4, arg5);
        scr_globaltile_delete("Location", arg4, arg5);
    }
    
    scr_glmap_addLocation(arg4, arg5, arg0, arg1, arg2, arg3);
}
