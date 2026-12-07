function scr_globalmapHighlightDestroy(arg0, arg1 = true)
{
    with (arg0)
    {
        if (arg1 && hoverID != -4)
        {
            draw = false;
            scr_hoverDestroy(hoverID);
        }
        else
        {
            instance_destroy();
        }
    }
    
    return -4;
}
