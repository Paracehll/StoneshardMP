function scr_unitTurnGetDamageFromTileMark(arg0 = true)
{
    var _is_flying = is_flying;
    
    with (c_tile_mark)
    {
        if ((position_check && arg0) || (!arg0 && !position_check))
        {
            if (!_is_flying || object_is_ancestor(object_index, o_invisible_mark))
            {
                if (!delay)
                {
                    var _size_self = array_length(placelist);
                    var _size_other = array_length(other.placelist);
                    var _is_found = false;
                    
                    for (var i = 0; i < _size_self; i += 2)
                    {
                        var _self_x = grid_x + placelist[i];
                        var _self_y = grid_y + placelist[i + 1];
                        
                        for (var j = 0; j < _size_other; j += 2)
                        {
                            var _other_x = other.grid_x + other.placelist[j];
                            var _other_y = other.grid_y + other.placelist[j + 1];
                            
                            if (_self_x == _other_x && _self_y == _other_y)
                            {
                                if (instance_exists(o_controller))
                                    ds_grid_set(o_controller.posgrid, _self_x, _self_y, other.id);
                                
                                targ = other.id;
                                event_user(7);
                                _is_found = true;
                                break;
                            }
                        }
                        
                        if (_is_found)
                            break;
                    }
                }
            }
        }
    }
}
