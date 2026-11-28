function scr_array_get_first_index(arg0, arg1)
{
    var array = arg1;
    
    for (var i = 0; i < array_height_2d(array); i++)
    {
        if (array[i][0] == arg0)
            return i;
    }
    
    return 0;
}
