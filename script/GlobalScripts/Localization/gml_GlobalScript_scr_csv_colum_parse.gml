function scr_csv_colum_parse(arg0, arg1, arg2)
{
    var param = arg0;
    var num = arg1;
    var array = arg2;
    var array_size = array_length_2d(array, num);
    
    for (var i = 0; i < array_size; i++)
    {
        if (array[0][i] == param)
            return array[num][i];
    }
    
    return 0;
}
