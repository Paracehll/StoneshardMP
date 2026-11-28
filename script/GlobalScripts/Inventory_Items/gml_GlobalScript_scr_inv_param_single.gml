function scr_inv_param_single(arg0, arg1)
{
    var _result = 0;
    
    with (arg1)
    {
        with (children)
        {
            if (equipped)
            {
                var respond = string_to_real(ds_map_find_value(data, arg0));
                
                if (!__is_undefined(respond))
                {
                    if (respond > 0)
                        _result = respond - ds_map_find_value_ext(crash_value_map, arg0, 0);
                    else
                        _result = respond;
                }
            }
        }
    }
    
    return _result;
}
