function scr_struct_merge(arg0, arg1, arg2 = false, arg3 = true)
{
    var _keys = variable_struct_get_names(arg0);
    var _count = array_length(_keys);
    var _target = arg2 ? {} : arg1;
    var i = _count - 1;
    
    while (i >= 0)
    {
        var _key = _keys[i];
        
        if (variable_struct_exists(arg1, _key) && !arg3)
        {
            if (arg2)
                variable_struct_set(_target, _key, variable_struct_get(arg1, _key));
        }
        else
        {
            variable_struct_set(_target, _key, variable_struct_get(arg0, _key));
        }
        
        i--;
    }
    
    return _target;
}

function scr_struct_merge_from_dsmap(arg0, arg1, arg2 = false, arg3 = true)
{
    var _keys = ds_map_keys_to_array(arg1);
    var _count = array_length(_keys);
    var _target = arg2 ? {} : arg0;
    var i = _count - 1;
    
    while (i >= 0)
    {
        var _key = _keys[i];
        
        if (variable_struct_exists(arg0, _key) && !arg3)
        {
            if (arg2)
                variable_struct_set(_target, _key, variable_struct_get(arg0, _key));
        }
        else
        {
            variable_struct_set(_target, _key, ds_map_find_value(arg1, _key));
        }
        
        i--;
    }
    
    return _target;
}
