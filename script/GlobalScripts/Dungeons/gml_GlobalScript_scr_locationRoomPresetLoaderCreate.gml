function scr_locationRoomPresetLoaderCreate(arg0, arg1, arg2, arg3 = 5)
{
    var _loaderID = instance_create_depth(-50, -50, 0, o_roomEntityLoader);
    
    with (_loaderID)
    {
        locationTag = arg0;
        roomTag = arg1;
        presetTag = arg2;
        
        if (arg3 == -1)
            event_perform(ev_alarm, 0);
        else
            alarm[0] = arg3;
    }
}
