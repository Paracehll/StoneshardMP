function scr_unit_skill_count(arg0, arg1, arg2 = -4, arg3 = -4, arg4 = -4, arg5 = -4, arg6 = false, arg7 = false)
{
    var _result = 0;
    
    if (arg6)
        _result = [];
    
    if (!instance_is(arg0, 3804))
        return _result;
    
    with (arg0)
    {
        var _is_player = is_player();
        var _is_branch_check = arg2 != -4 && arg2 != "all";
        var _is_category_check = arg3 != -4;
        var _is_branch_array = is_array(arg2);
        var _is_class_check = arg4 != -4;
        var _is_target_check = arg5 != -4;
        var _skill_current_check = global.__skill_current_check;
        var _skill_current = global.__skill_current;
        
        if (_skill_current_check && global.__skill_unit != id)
            _skill_current_check = false;
        
        if (_is_player)
        {
            with (o_skill_ico)
            {
                if (passive)
                    continue;
                
                if (!is_open)
                    continue;
                
                if (!is_player(owner))
                    continue;
                
                if (!can_skill_use)
                    continue;
                
                var _is_continue = false;
                var _key = skill;
                
                if (_skill_current_check)
                {
                    if (_skill_current == _key)
                        continue;
                }
                
                if (_is_branch_check)
                {
                    var _branch = scr_get_value_Dmap(_key, "Branch");
                    
                    if (_is_branch_array)
                    {
                        if (array_indexof(arg2, _branch) == -1)
                            _is_continue = true;
                    }
                    else
                    {
                        _is_continue = _branch != arg2;
                    }
                    
                    if (_is_continue)
                        continue;
                }
                
                if (_is_category_check)
                {
                    var _list = scr_get_value_Dmap(_key, "Category");
                    
                    if (_list == 0)
                        continue;
                    
                    if (ds_list_find_index(_list, arg3) == -1)
                        continue;
                }
                
                if (_is_class_check)
                {
                    var _skill_class = scr_get_value_Dmap(_key, "Class");
                    
                    if (arg4 != _skill_class)
                        continue;
                }
                
                if (_is_target_check)
                {
                    var _skill_target = scr_get_value_Dmap(_key, "Target");
                    
                    if (arg5 != _skill_target)
                        continue;
                }
                
                var _kd = scr_get_value_Dmap(_key, "KD");
                
                if (arg7)
                {
                    if (!arg6)
                        _result++;
                    else
                        array_push(_result, _key);
                }
                else if (arg1)
                {
                    if (_kd)
                    {
                        if (!arg6)
                            _result++;
                        else
                            array_push(_result, _key);
                    }
                }
                else if (!_kd)
                {
                    if (!arg6)
                        _result++;
                    else
                        array_push(_result, _key);
                }
            }
        }
        else
        {
            var _key = ds_map_find_first(map_skills);
            var _next_key = _key;
            var _count = ds_map_size(map_skills);
            
            repeat (_count)
            {
                _key = _next_key;
                _next_key = ds_map_find_next(map_skills, _next_key);
                var _is_continue = false;
                
                if (_skill_current_check)
                {
                    if (_skill_current == _key)
                        continue;
                }
                
                if (_is_branch_check)
                {
                    var _branch = scr_get_value_Dmap(_key, "Branch");
                    
                    if (_is_branch_array)
                    {
                        if (array_indexof(arg2, _branch) == -1)
                            _is_continue = true;
                    }
                    else
                    {
                        _is_continue = _branch != arg2;
                    }
                    
                    if (_is_continue)
                        continue;
                }
                
                if (_is_category_check)
                {
                    var _list = scr_get_value_Dmap(_key, "Category");
                    
                    if (_list == 0)
                        continue;
                    
                    if (ds_list_find_index(_list, arg3) == -1)
                        continue;
                }
                
                if (_is_class_check)
                {
                    var _skill_class = scr_get_value_Dmap(_key, "Class");
                    
                    if (arg4 != _skill_class)
                        continue;
                }
                
                if (_is_target_check)
                {
                    var _skill_target = scr_get_value_Dmap(_key, "Target");
                    
                    if (arg5 != _skill_target)
                        continue;
                }
                
                var _kd = scr_get_value_Dmap(_key, "KD");
                
                if (arg7)
                {
                    if (!arg6)
                        _result++;
                    else
                        array_push(_result, _key);
                }
                else if (arg1)
                {
                    if (_kd)
                    {
                        if (!arg6)
                            _result++;
                        else
                            array_push(_result, _key);
                    }
                }
                else if (!_kd)
                {
                    if (!arg6)
                        _result++;
                    else
                        array_push(_result, _key);
                }
            }
        }
    }
    
    return _result;
}

function scr_unit_skill_get_value(arg0, arg1, arg2)
{
    var _result = -1;
    
    with (arg0)
    {
        if (is_player())
        {
            with (o_skill_ico)
            {
                if (skill != arg1)
                    continue;
                
                _result = scr_get_value_Dmap(arg1, arg2);
                break;
            }
        }
        else if (arg2 == "Range")
        {
            return scr_enemy_skill_range_get(arg1, id);
        }
        else if (ds_map_exists(map_skills, arg1))
        {
            _result = scr_get_value_Dmap(arg1, arg2);
        }
    }
    
    return _result;
}
