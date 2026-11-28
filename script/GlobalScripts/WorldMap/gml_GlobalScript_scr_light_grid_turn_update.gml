function scr_light_grid_turn_update()
{
    with (c_nightlight)
        event_user(0);
    
    ds_grid_clear(global.__light_grid, 0);
    ds_grid_clear(global.__light_grid_fire, -4);
    global.__light_grid_player_nearest_index = 0;
    var _player_x = -1;
    var _player_y = -1;
    var _player_vsn = 0;
    
    with (o_player)
    {
        _player_x = grid_x;
        _player_y = grid_y;
        _player_vsn = VSN;
    }
    
    var _count = array_length(global.__light_grid_array);
    
    for (var i = 0; i < _count; i++)
    {
        var _instance = global.__light_grid_array[i];
        
        if ((!instance_exists(_instance) && !scr_instanceExistsCulled(_instance)) || _instance.is_light_to_remove_from_array)
        {
            array_delete(global.__light_grid_array, i, 1);
            i--;
            _count--;
            
            if (ds_map_exists(global.__light_grid_map, _instance))
                ds_map_delete(global.__light_grid_map, _instance);
        }
        else
        {
            if (_instance.is_spotlight)
            {
                if (_instance.alpha <= 0)
                    continue;
                
                if (_instance.is_spotlight_radius_calc)
                {
                    with (_instance)
                    {
                        light_radius = 1;
                        grid_x = x div 26;
                        grid_y = y div 26;
                    }
                }
            }
            
            if (!_instance.light_is_active)
            {
            }
            else
            {
                var _x = _instance.x;
                var _y = _instance.y;
                
                with (_instance.light_parent_instance)
                {
                    _x = x;
                    _y = y;
                }
                
                var _light_x = _x div 26;
                var _light_y = _y div 26;
                var _light_radius = _instance.light_radius;
                _instance.light_x = _light_x;
                _instance.light_y = _light_y;
                scr_light_grid_set_disk(global.__light_grid, _light_x, _light_y, _light_radius, 1);
                var _is_can_viewed = false;
                var _subdistance = point_distance(_player_x, _player_y, _light_x, _light_y);
                
                if (_subdistance <= (_player_vsn + _light_radius))
                {
                    global.__light_grid_player_nearest[global.__light_grid_player_nearest_index] = _instance;
                    global.__light_grid_player_nearest_index++;
                    _is_can_viewed = true;
                }
                
                var _is_can_viewed_prev = _instance.is_light_can_viewed;
                var _instance_parent = _instance.light_parent_instance;
                var _instance_parent_exists = instance_exists(_instance_parent);
                
                if (_instance_parent_exists)
                {
                    if (_is_can_viewed && !is_player(_instance_parent))
                    {
                        var _in_black_fog = false;
                        var _in_fog = false;
                        
                        with (_instance_parent)
                        {
                            if (!object_is(object_index, 3804))
                                continue;
                            
                            _in_black_fog = scr_isInFog(x, y, false, false);
                            _in_fog = scr_isInFog(x, y, false, true);
                        }
                        
                        if (_in_fog && !_in_black_fog)
                        {
                            with (scr_hearing_indicator_create(_instance_parent))
                            {
                                isDuration = false;
                                turns = 10;
                            }
                        }
                        else
                        {
                            with (o_hearing_indicator)
                            {
                                if (owner == _instance_parent)
                                {
                                    isDuration = true;
                                    turns = 0;
                                }
                            }
                        }
                    }
                    else
                    {
                        with (_instance_parent)
                        {
                            if (!object_is(object_index, 3804))
                                continue;
                            
                            with (o_hearing_indicator)
                            {
                                if (owner == _instance_parent)
                                {
                                    isDuration = true;
                                    turns = 0;
                                }
                            }
                        }
                    }
                }
                
                _instance.is_light_can_viewed = _is_can_viewed;
                
                if (_instance.light_pyrophobia_force)
                    ds_grid_set_region(global.__light_grid_fire, _light_x - 3, _light_y - 3, _light_x + 3, _light_y + 3, _instance.id);
            }
        }
    }
}
