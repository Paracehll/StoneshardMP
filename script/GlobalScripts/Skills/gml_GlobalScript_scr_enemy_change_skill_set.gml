function scr_enemy_change_skill_set(arg0)
{
    var _set = ds_map_find_value(skill_sets_map, arg0);
    var _default_set = ds_map_find_value(skill_sets_map, UnknownEnum.Value_0);
    skill_active_set = [];
    var _size = ds_list_size(pass_skill);
    
    for (var i = 0; i < _size; i++)
    {
        with (ds_list_find_value(pass_skill, i))
            is_open = false;
    }
    
    scr_apply_skill_set(_default_set);
    scr_apply_skill_set(_set);
}

function scr_apply_skill_set(arg0)
{
    if (__is_undefined(arg0))
        return false;
    
    var _len = array_length(arg0);
    
    for (var i = 0; i < _len; i++)
    {
        var _skill = arg0[i];
        
        if (is_string(_skill))
        {
            array_push(skill_active_set, _skill);
            var _num = scr_array_get_first_index(_skill, global.skills_stat_csv);
            var _range = string(global.skills_stat_csv[_num][3]);
            var _data = ds_map_find_value(map_skills, _skill);
            
            if (!__is_undefined(_data))
                scr_enemy_skill_set_range(_skill, _range, _data);
        }
        else
        {
            _skill.is_open = true;
        }
    }
}

enum UnknownEnum
{
    Value_0
}
