function scr_smoothSaveSleep(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
{
    if (variable_global_exists("__smh_scr_smoothSaveSleep"))
    {
        if (global.__smh_scr_smoothSaveSleep)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_smoothSaveSleep", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg3 == undefined)
        arg3 = true;
    
    if (arg4 == undefined)
        arg4 = true;
    
    if (arg5 == undefined)
        arg5 = true;
    
    if (arg6 == undefined)
        arg6 = room;
    
    if (arg7 == undefined)
        arg7 = room_speed;
    
    if (arg8 == undefined)
        arg8 = -1;
    
    var _eventsArray = [];
    
    if (arg6 != -4 || arg4)
        array_push(_eventsArray, 4);
    
    if (arg4)
        array_push(_eventsArray, 5);
    
    var _smoothChanger = scr_smoothRoomChange(arg6, _eventsArray, arg7, true, arg8);
    
    if (_smoothChanger != -4)
    {
        if (arg4)
        {
            scr_slotSaveTitleKeyPrepare();
            scr_slotSaveScreenshotPrepare();
            scr_loadingCreate(4019, ds_list_find_value(global.other_hover, 61));
        }
        
        if (arg1 == -4)
        {
            show_error_message("SLEEP TYPE NOT FOUND", "Owner name: " + string(object_get_name(arg0.object_index)));
        }
        else
        {
            with (instance_create_depth(-50, -50, 0, o_sleepController))
            {
                smoothChanger = _smoothChanger;
                owner = arg0;
                sleepType = arg1;
                sleepHours = arg2;
                sleepSave = arg4;
                sleepTimeUpdate = arg3;
                sleepActionsLog = arg5;
            }
        }
    }
}
