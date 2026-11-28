function scr_unit_skill_get_priority(arg0, arg1 = false)
{
    scr_unit_skill_cache_update(arg0);
    
    if (arg1)
        return array_get(variable_struct_get(unit_skill_cache, arg0), 2);
    
    return array_get(variable_struct_get(unit_skill_cache, arg0), 0);
}
