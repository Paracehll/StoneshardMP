function scr_slotMapSave(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_slotMapSave"))
    {
        if (global.__smh_scr_slotMapSave)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_slotMapSave", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _slotDirPath = scr_slotGetPath(arg0);
    var _salt = scr_slotGetSalt(arg0);
    scr_dsMapSave(_slotDirPath, "character.map", arg1, _salt, 1);
}
