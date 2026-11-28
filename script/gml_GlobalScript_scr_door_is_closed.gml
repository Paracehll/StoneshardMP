function scr_door_is_closed(arg0)
{
    with (arg0)
    {
        if (image_speed == 0)
            return !is_execute;
        else if (image_speed > 0)
            return false;
        else
            return true;
    }
    
    return false;
}
