function scr_locationPositionTrigger(arg0, arg1, arg2, arg3, arg4)
{
    switch (arg4)
    {
        case "load":
            scr_enterMarkersClear(arg0, arg1);
            break;
        
        case "sleepBiome":
            scr_globaltile_situations_validate(arg0, arg1);
            scr_globaltile_situations_discover(arg0, arg1);
            break;
        
        case "sleep":
            scr_locationTriggerLeave(arg2, arg3);
            scr_locationTriggerEnter(arg0, arg1);
            scr_globaltile_situations_validate();
            scr_globaltile_situations_discover(arg0, arg1);
            break;
        
        case "transition":
            scr_locationTriggerLeave(arg2, arg3);
            scr_locationTriggerEnter(arg0, arg1);
            scr_globaltile_situations_validate();
            scr_globaltile_situations_discover(arg0, arg1);
            scr_enterMarkersClear(arg0, arg1);
            break;
    }
}
