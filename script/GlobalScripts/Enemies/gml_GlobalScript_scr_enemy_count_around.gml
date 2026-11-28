function scr_enemy_count_around(arg0 = 1, arg1 = false, arg2 = false, arg3 = false, arg4 = id, arg5 = false, arg6 = false, arg7 = -1)
{
    var _count = 0;
    var _nearest = -4;
    var _enemy_array = [];
    
    if (instance_exists(arg4))
    {
        var _array_size = array_length(arg4.combat_array);
        var _id = id;
        var _is_summon = object_is_ancestor(object_index, o_summoned_entity);
        
        with (o_unit)
        {
            var _distance_min = scr_tile_distance_min(id, arg4);
            var _distance_check = _distance_min > arg7 && _distance_min <= arg0;
            
            if ((id != arg4 && id != _id) && HP > 0 && _distance_check)
            {
                if (arg6)
                {
                    if (!scr_enemy_vision_check(id, _id, true))
                        continue;
                }
                
                if (state != "KO" && state != "jailed" && !is_ignored_by_enemies)
                {
                    if ((_is_summon || object_is_ancestor(object_index, o_summoned_entity)) && (owner == _id || owner == _id.owner || id == _id.owner))
                    {
                    }
                    else
                    {
                        var _is_add = false;
                        
                        if (array_indexof(arg4.threat_array, subfaction_key) != -1)
                            _is_add = true;
                        
                        if (!_is_add)
                        {
                            for (var i = 0; i < _array_size; i++)
                            {
                                if (subfaction_key == arg4.combat_array[i] || (arg5 && !is_neutral))
                                {
                                    _is_add = true;
                                    break;
                                }
                            }
                        }
                        
                        if (_is_add)
                        {
                            if (arg3)
                                _enemy_array[_count] = id;
                            
                            _count++;
                            
                            if (arg2)
                                return true;
                            
                            if (arg1 && !ds_list_empty(lock_turn))
                                _count++;
                        }
                    }
                }
            }
        }
    }
    
    if (arg3)
        return _enemy_array;
    else
        return _count;
}

function scr_unit_enemy_nearest(arg0, arg1, arg2 = false, arg3 = id)
{
    if (arg2)
    {
        arg0 *= 26;
        arg1 *= 26;
    }
    
    var _distance_min = 999999;
    var _result = -4;
    
    with (o_enemy)
    {
        if (id == arg3)
            continue;
        
        if (!scr_unit_target_is_enemy(id, arg3))
            continue;
        
        var _distance = scr_tile_distance_xy(x, y, arg0, arg1, false);
        
        if (_distance < _distance_min)
        {
            _distance_min = _distance;
            _result = id;
        }
    }
    
    return _result;
}

function scr_unit_near_count(arg0, arg1, arg2 = false, arg3 = id, arg4 = true)
{
    if (!arg2)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
    }
    
    var _result = 0;
    var _faction_key = arg3.faction_key;
    var _combat_array = arg3.combat_array;
    var _posgrid = o_controller.posgrid;
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            if (i == 0 && j == 0)
                continue;
            
            var _cx = arg0 + i;
            var _cy = arg1 + j;
            
            with (ds_grid_get_ext(_posgrid, _cx, _cy, -4))
            {
                if (!object_is(object_index, 3804))
                    continue;
                
                if (arg4)
                {
                    if (!scr_unit_target_is_ally(id, arg3))
                        continue;
                }
                else if (!scr_unit_target_is_enemy(id, arg3))
                {
                    continue;
                }
                
                _result++;
            }
        }
    }
    
    return _result;
}
