function scr_globalmapRedraw(arg0, arg1 = -999999, arg2 = 999999, arg3 = -999999, arg4 = 999999)
{
    with (arg0)
    {
        if (rectangle_in_rectangle(arg1, arg3, arg2, arg4, startGridX - 1, startGridY - 1, endGridX + 1, endGridY + 1) > 0)
            surfaceRedraw = true;
    }
}
