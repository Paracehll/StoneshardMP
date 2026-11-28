function scr_smoothSaveExit()
{
    if (variable_global_exists("__smh_scr_smoothSaveExit"))
    {
        if (global.__smh_scr_smoothSaveExit)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_smoothSaveExit", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _smoothChanger = scr_smoothRoomChange(-4, [4, 7, 14, 3]);
    
    if (_smoothChanger != -4)
    {
        scr_slotSaveTitleKeyPrepare();
        scr_slotSaveScreenshotPrepare();
        scr_loadingCreate(-4, "N/A", room_speed * 2);
    }
}
