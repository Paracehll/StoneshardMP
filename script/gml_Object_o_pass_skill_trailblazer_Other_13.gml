event_inherited();

if (is_open)
{
    with (o_footsteps)
        instance_destroy();
    
    with (o_enemy)
    {
        if (!visible && scr_tile_distance(5376, id) <= (o_player.VSN * 1))
            scr_hearing_indicator_create();
        
        if (footsteps_sprite == 9502)
            continue;
        
        var _size = ds_list_size(trail_list);
        var _is_visible = false;
        var _x, _y;
        
        for (var i = 0; i < _size; i += 2)
        {
            _x = ds_list_find_value(trail_list, i);
            _y = ds_list_find_value(trail_list, i + 1);
            
            if (scr_isInFog(_x, _y, 0))
            {
                _is_visible = true;
                break;
            }
        }
        
        var _xp = x;
        var _yp = y;
        
        if (global.floor_counter == 0 && (_is_visible || !global.fog))
        {
            for (var i = 0; i < _size; i += 2)
            {
                _xp = _x;
                _yp = _y;
                _x = ds_list_find_value(trail_list, i);
                _y = ds_list_find_value(trail_list, i + 1);
                
                if (scr_is_ground(_x, _y) == 1)
                {
                    with (instance_create_depth(_x, _y, 0, o_footsteps))
                    {
                        sprite_index = other.footsteps_sprite;
                        alarm[0] = i;
                        
                        switch (point_direction(_xp, _yp, _x, _y))
                        {
                            case 0:
                                image_index = 2;
                                break;
                            
                            case 90:
                                image_index = 0;
                                break;
                            
                            case 180:
                                image_index = 3;
                                break;
                            
                            case 270:
                                image_index = 1;
                                break;
                            
                            case 45:
                                image_index = 4;
                                break;
                            
                            case 135:
                                image_index = 5;
                                break;
                            
                            case 315:
                                image_index = 6;
                                break;
                            
                            case 225:
                                image_index = 7;
                                break;
                        }
                    }
                }
                
                _xp = _x;
                _yp = _y;
            }
        }
    }
}
