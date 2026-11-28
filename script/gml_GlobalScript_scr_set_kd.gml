function scr_set_kd()
{
    var _forced = false;
    
    if (argument_count > 3)
        _forced = argument[3];
    
    var map = ds_map_find_value(map_skills, argument[0]);
    
    if (!__is_undefined(map))
    {
        if (ds_map_find_value(map, "max_KD") != 0 || _forced)
        {
            var _value = math_round(argument[2]);
            
            if (_value < 0)
                _value = 0;
            
            ds_map_replace(map, argument[1], _value);
            scr_skill_kd_done(_value, map);
        }
    }
}
