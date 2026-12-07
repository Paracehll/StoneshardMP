function scr_skill_map_processor()
{
    var _add_value = 1;
    var _duration = 1;
    var _target = 5376;
    
    if (argument_count > 0)
        _add_value = argument[0];
    
    if (argument_count > 1)
        _duration = argument[1];
    
    if (argument_count > 2)
        _target = argument[2];
    
    var _key = ds_map_find_first(data);
    
    for (var i = 0; i < ds_map_size(data); i++)
    {
        with (scr_temp_incr_atr(_key, ds_map_find_value(data, _key) * _add_value, _duration, _target, _target, true, false))
            can_save = false;
        
        _key = ds_map_find_next(data, _key);
    }
}
