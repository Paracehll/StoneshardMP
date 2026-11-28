function scr_array_get_num(arg0, arg1)
{
    for (i = 0; i < array_height_2d(arg0); i++)
    {
        if (arg0[i][1] == arg1)
            return i;
    }
}
