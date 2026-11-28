function scr_enemy_skill_add_to_set(arg0, arg1)
{
    var _skill_sets_array = ds_map_find_value(skill_sets_map, arg0);
    
    if (__is_undefined(_skill_sets_array))
        _skill_sets_array = [];
    
    if (!scr_array_contains(_skill_sets_array, arg1))
    {
        array_push(_skill_sets_array, arg1);
        ds_map_set(skill_sets_map, arg0, _skill_sets_array);
    }
}
