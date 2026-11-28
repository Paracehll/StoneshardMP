function scr_journalRepButtonCreate(arg0, arg1, arg2, arg3 = -4, arg4 = -4)
{
    var _button = scr_guiCreateInteractive(arg0, 6755, arg0.depth - 1);
    
    with (_button)
    {
        locationKey = arg2;
        text = ds_map_find_value(global.location_titles, arg2);
        guiWidth = arg1;
        
        if (arg3 == -4 && arg4 == -4)
        {
            disabled = true;
        }
        else
        {
            globalX = arg3;
            globalY = arg4;
            key = locationKey + "_" + string(globalX) + "_" + string(globalY);
        }
        
        event_user(15);
    }
    
    return _button;
}
