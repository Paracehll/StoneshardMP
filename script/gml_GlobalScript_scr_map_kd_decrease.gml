function scr_map_kd_decrease(arg0 = 1)
{
    var _is_change_kd = false;
    
    if (map_skills != -4)
    {
        var size = ds_map_size(map_skills);
        var map = ds_map_find_first(map_skills);
        
        for (var i = 0; i < size; i++)
        {
            var _include_map = ds_map_find_value(map_skills, map);
            var _cd = ds_map_find_value(_include_map, "KD");
            
            if (_cd > 0 && _cd < 900)
            {
                _is_change_kd = true;
                var _value = round(_cd - arg0);
                ds_map_replace(_include_map, "KD", _value);
            }
            
            map = ds_map_find_next(map_skills, map);
        }
    }
    
    return _is_change_kd;
}
