function scr_buff_buffer_add(arg0, arg1 = true)
{
    var _key = ds_map_find_first(data);
    var _size = ds_map_size(data);
    
    for (var j = 0; j < _size; j++)
    {
        var _value = ds_map_find_value(data, _key);
        var _exist_value = ds_map_find_value(arg0, _key);
        var _test_value = _value;
        
        if (!__is_undefined(_exist_value))
            _value += _exist_value;
        
        ds_map_replace(arg0, _key, _value);
        var _source = scr_actionsLogGetName(id);
        
        if (object_index == o_temp_incr_atr)
        {
            if (instance_exists(source))
                _source = scr_actionsLogGetName(source);
            else
                _source = object_get_name(source);
        }
        
        if (arg1)
            scr_add_atr_source(_key, _test_value, duration, _source);
        
        _key = ds_map_find_next(data, _key);
    }
}
