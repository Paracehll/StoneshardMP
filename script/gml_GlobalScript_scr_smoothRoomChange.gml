function scr_smoothRoomChange(arg0, arg1, arg2, arg3, arg4)
{
    if (variable_global_exists("__smh_scr_smoothRoomChange"))
    {
        if (global.__smh_scr_smoothRoomChange)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_smoothRoomChange", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = [];
    
    if (arg2 == undefined)
        arg2 = room_speed / 2;
    
    if (arg3 == undefined)
        arg3 = true;
    
    if (arg4 == undefined)
        arg4 = -1;
    
    var _smoothRoomChanger = -4;
    
    if (!instance_exists(o_smoothRoomChanger))
    {
        _smoothRoomChanger = instance_create_depth(-50, -50, 0, o_smoothRoomChanger);
        
        with (_smoothRoomChanger)
        {
            eventsArray = arg1;
            eventsArrayLength = array_length(eventsArray);
            eventsDelay = arg2;
            roomNext = arg0;
            
            if (arg3)
            {
                overlay = scr_guiCreateSimple(global.guiBaseContainerVisible, 4019);
                
                with (overlay)
                    alarm[0] = arg4;
            }
        }
    }
    
    return _smoothRoomChanger;
}
