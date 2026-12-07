function scr_skill_category_change_KD(arg0, arg1 = 1, arg2 = -4, arg3 = "", arg4 = "")
{
    var _count = 0;
    
    with (arg0)
    {
        if (arg3 == "" || arg3 == class)
        {
            var _size = array_length(skill);
            
            for (var i = 0; i < _size; i++)
            {
                if (!is_string(skill[i]))
                {
                    with (skill[i])
                    {
                        if (!object_is_ancestor(object_index, o_skill_passive))
                        {
                            if (!is_open)
                            {
                            }
                            else
                            {
                                var _category_list = scr_get_value_Dmap(skill, "Category");
                                
                                if (arg4 == "" || (_category_list != 0 && ds_list_find_index(_category_list, arg4) >= 0))
                                {
                                    if (arg2 == object_index)
                                    {
                                    }
                                    else
                                    {
                                        var _is_change_kd = false;
                                        
                                        repeat (arg1)
                                        {
                                            var _res = scr_map_kd_decrease();
                                            
                                            if (_is_change_kd == false)
                                                _is_change_kd = _res;
                                            
                                            with (child_skill)
                                                scr_map_kd_decrease();
                                        }
                                        
                                        if (_is_change_kd)
                                            _count++;
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }
    }
    
    return _count;
}

function scr_skill_category_change_KD_enemy(arg0, arg1, arg2 = -4, arg3 = -4, arg4 = "", arg5 = "")
{
    var _count = 0;
    
    with (arg0)
    {
        if (arg1 > 0 && scr_passive_skill_is_open(268))
            return false;
        
        if (arg2 == -4)
        {
            var _size = array_length(skill_id_name);
            
            for (var i = 0; i < _size; i++)
            {
                var _skill = skill_id_name[i];
                var _category_list = scr_get_value_Dmap(_skill, "Category");
                
                if (arg4 == "" || (_category_list != 0 && ds_list_find_index(_category_list, arg4) >= 0))
                {
                    if (arg5 == "" || arg5 == scr_get_value_Dmap(_skill, "Class"))
                    {
                        var _current_kd = scr_get_value_Dmap(_skill, "KD");
                        scr_set_kd(_skill, "KD", max(0, _current_kd + arg1));
                    }
                }
            }
        }
        else
        {
            var _size = array_length(skill_id_name);
            
            for (var i = 0; i < _size; i++)
            {
                var _skill = skill_id_name[i];
                var _skill_branch = scr_get_value_Dmap(_skill, "Branch");
                
                if (_skill_branch == arg2 && arg3 != _skill)
                {
                    var _current_kd = scr_get_value_Dmap(_skill, "KD");
                    scr_set_kd(_skill, "KD", max(0, _current_kd + arg1));
                    _count++;
                }
            }
        }
    }
    
    return _count;
}

function scr_skill_change_KD_enemy(arg0, arg1 = -1, arg2 = false)
{
    var _current_kd = scr_get_value_Dmap(arg0, "KD");
    
    if (!arg2 || _current_kd > 0)
        scr_set_kd(arg0, "KD", max(0, _current_kd + arg1));
}

function scr_skill_change_KD(arg0, arg1 = -1, arg2 = false)
{
    with (arg0)
    {
        if (!passive && is_open)
        {
            var _current_kd = scr_get_value_Dmap(skill, "KD");
            
            if (!arg2 || _current_kd > 0)
            {
                scr_set_kd(skill, "KD", max(0, _current_kd + arg1));
                
                with (child_skill)
                    scr_set_kd(skill, "KD", max(0, _current_kd + arg1));
            }
        }
    }
}
