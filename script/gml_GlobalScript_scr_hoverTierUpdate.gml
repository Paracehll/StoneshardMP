function scr_hoverTierUpdate(arg0, arg1, arg2 = true)
{
    with (arg0)
    {
        tierIndex = arg1 - 1;
        tierDraw = arg2;
        
        if (tierDraw)
        {
            tierWidth = 2 * surfaceScale;
            tierHeight = 1 * surfaceScale;
        }
        else
        {
            tierWidth = 0;
            tierHeight = 0;
        }
        
        if (alarm[0] == -1)
            contentRecreate = true;
    }
}
