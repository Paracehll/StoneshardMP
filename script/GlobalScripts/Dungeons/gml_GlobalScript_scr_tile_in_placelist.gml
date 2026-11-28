function scr_tile_in_placelist(arg0, arg1, arg2, arg3 = false)
{
    if (!arg3)
    {
        arg1 = arg1 div 26;
        arg2 = arg2 div 26;
    }
    
    var _result = false;
    
    with (arg0)
    {
        if (variable_instance_exists(id, "placelist"))
        {
            var _instance_x = x div 26;
            var _instance_y = y div 26;
            var _count = array_length(placelist);
            
            for (var i = 0; i < _count; i += 2)
            {
                if (arg1 == (_instance_x + placelist[i]) && arg2 == (_instance_y + placelist[i]))
                {
                    _result = true;
                    break;
                }
            }
        }
    }
    
    return _result;
}
