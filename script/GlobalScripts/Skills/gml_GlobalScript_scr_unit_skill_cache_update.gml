function scr_unit_skill_cache_update(arg0)
{
    if (!variable_struct_exists(unit_skill_cache, arg0))
    {
        var _priority = scr_skill_get_priority_new(arg0);
        var _extra = scr_skill_extra_validate(arg0, id, skill_target);
        _priority += scr_skill_attack_buff_validate(id, arg0);
        _priority += _extra;
        var _can_use = scr_use_skill_or_not(arg0, skill_target);
        variable_struct_set(unit_skill_cache, arg0, [_priority, _can_use, _extra, skill_target]);
    }
}
