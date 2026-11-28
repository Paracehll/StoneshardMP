function scr_create_smth_around(arg0, arg1, arg2, arg3, arg4, arg5 = 100)
{
    var _array = [];
    var i = -arg1;
    
    while (i <= arg1)
    {
        var j = -arg1;
        
        while (j <= arg1)
        {
            if (scr_chance_value(arg5))
            {
                if (arg4 && i == 0 && j == 0)
                {
                }
                else
                {
                    array_push(_array, instance_create_depth(arg2 + (26 * i), arg3 + (26 * j), 0, arg0));
                }
            }
            
            j++;
        }
        
        i++;
    }
    
    return _array;
}
