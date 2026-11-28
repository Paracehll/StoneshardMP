function scr_enemy_consum_get_priority()
{
    try
    {
        if (!instance_exists(argument[0]))
            exit;
        
        var _consum_index = argument[0].object_index;
        var _points = 0;
        var _tileArray = argument[1];
        
        switch (_consum_index)
        {
            case 6185:
                _points = 0;
                
                if (scr_instance_exists_in_list(6043))
                {
                    _points += 2;
                    var _enemy_near = scr_enemy_count_around(1);
                    
                    if (_enemy_near > 0 && HP < (max_hp * 0.3))
                        _points -= 10;
                    
                    with (target)
                    {
                        var _distance = scr_tile_distance(id, other.id);
                        
                        if (_distance <= other.range && other.HP > (other.max_hp * 0.5) && HP < (max_hp * 0.3))
                            _points -= 10;
                    }
                    
                    if (_enemy_near == 0)
                        _points += 5;
                }
                
                break;
            
            case 6186:
                _points = 0;
                
                if (scr_instance_exists_in_list(5965))
                {
                    if (scr_instance_exists_in_list(5966))
                        _points += 1;
                    
                    if (scr_instance_exists_in_list(5969))
                        _points += 2;
                    
                    if (scr_instance_exists_in_list(5971))
                        _points += 3;
                    
                    var _enemy_near = scr_enemy_count_around(1);
                    
                    if (_enemy_near == 0)
                        _points += 5;
                    
                    if (_enemy_near > 0 && HP < (max_hp * 0.3))
                        _points -= 10;
                    
                    with (target)
                    {
                        var _distance = scr_tile_distance(id, other.id);
                        
                        if (_distance <= other.range && other.HP > (other.max_hp * 0.5) && HP < (max_hp * 0.3))
                            _points -= 10;
                    }
                }
                
                break;
            
            case 6187:
                _points = 0;
                var _hp_points = scr_enemy_skill_hp_points(30);
                _points += (_hp_points * 1);
                
                if (scr_enemy_count_around(1) == 0)
                    _points += (_hp_points * 6);
                
                if (HP < (max_hp * 0.5))
                    _points += 4;
                
                with (target)
                {
                    var _distance = scr_tile_distance(id, other.id);
                    
                    if (_distance <= other.range && other.HP > (other.max_hp * 0.5) && HP < (max_hp * 0.3))
                        _points -= 10;
                }
                
                break;
            
            case 413:
                if (instance_exists(o_b_flesh_pile))
                {
                    var _distance = scr_tile_distance(id, target);
                    
                    if (_distance == 1)
                    {
                        if (scr_use_skill_or_not("Fling_Away"))
                            _points = 100;
                    }
                    else if (!scr_enemy_vision_check(target))
                    {
                        _points = 100;
                    }
                }
                
                _points /= 10;
                break;
            
            case 6188:
                if (state != "flee")
                {
                    var _nearest = instance_nearest(x, y, o_trap);
                    
                    if (_nearest)
                    {
                        if (!_nearest.is_disarm)
                        {
                            if (ds_list_find_index(trap_found_list, _nearest) >= 0)
                            {
                                if (scr_tile_distance(id, _nearest) == 1 && scr_tile_distance(id, target) > 1)
                                {
                                    var _x = _tileArray[0];
                                    var _y = _tileArray[1];
                                    
                                    if (_nearest.grid_x == (_x div 26) && _nearest.grid_y == (_y div 26))
                                        _points = 100;
                                }
                            }
                        }
                    }
                }
                
                _points /= 10;
                break;
        }
        
        return _points;
    }
    catch (_exception)
    {
        var _string = scr_exception_get_string(_exception);
        clipboard_set_text(_string);
        show_message(_string);
        return -20;
    }
    
    return 0;
}
