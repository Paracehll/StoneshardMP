function ds_map_fields_validate(arg0, arg1)
{
    var _key = ds_map_find_first(arg1);
    var _count = ds_map_size(arg1);
    
    repeat (_count)
    {
        if (!ds_map_exists(arg0, _key))
        {
            var _value = ds_map_find_value(arg1, _key);
            
            if (ds_map_is_list(arg1, _key))
            {
                _value = ds_list_clone(_value);
                ds_map_add_list(arg0, _key, _value);
            }
            else if (ds_map_is_map(arg1, _key))
            {
                _value = ds_map_clone(_value);
                ds_map_add_map(arg0, _key, _value);
            }
            else
            {
                ds_map_set(arg0, _key, _value);
            }
        }
        
        _key = ds_map_find_next(arg1, _key);
    }
    
    return arg0;
}
