function scr_buff_param(arg0)
{
    if (buffer_buff_data_size > 0)
    {
        var _result = ds_map_find_value(buffer_buff_data, arg0);
        
        if (!__is_undefined(_result))
            return _result;
    }
    
    return 0;
}
