function scr_unit_skill_can_use(arg0)
{
    scr_unit_skill_cache_update(arg0);
    return array_get(variable_struct_get(unit_skill_cache, arg0), 1);
}
