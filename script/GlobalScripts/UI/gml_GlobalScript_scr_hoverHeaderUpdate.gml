function scr_hoverHeaderUpdate(arg0, arg1 = "N/A", arg2 = true)
{
    with (arg0)
    {
        headerText = arg1;
        headerDraw = arg2;
        
        if (headerDraw)
        {
            headerWidth = sprite_get_width(s_hoverHeader) * surfaceScale;
            headerHeight = (sprite_get_height(s_hoverHeader) * surfaceScale) / 2;
        }
        else
        {
            headerWidth = 0;
            headerHeight = 0;
        }
        
        if (alarm[0] == -1)
            contentRecreate = true;
    }
}
