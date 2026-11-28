function scr_skill_extra_validate(arg0, arg1, arg2)
{
    if (!is_string(arg0))
    {
        show_debug_message("[ExtraSkillValidate] _skill is not a string.");
        return true;
    }
    
    if (__is_undefined(scr_array_get_first_index(arg0, global.skills_stat_csv)))
        show_debug_message("[ExtraSkillValidate] _skill '" + string(arg0) + "' not found.");
    
    if (!ds_map_exists(global.skill_extra_validate_map, arg0))
        ds_map_set(global.skill_extra_validate_map, arg0, []);
    
    var _array = ds_map_find_value_ext(global.skill_extra_validate_map, arg0);
    var _count = array_length(_array);
    var _validate = true;
    var _accum = 0;
    
    for (var i = 0; i < _count; i++)
        _accum += script_execute(_array[i], arg0, arg1, arg2);
    
    return _accum;
}
