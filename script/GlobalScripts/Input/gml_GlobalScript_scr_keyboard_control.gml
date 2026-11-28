function scr_keyboard_control(arg0, arg1)
{
    if (end_turn && !is_moving && !keyboard_check(vk_alt))
    {
        if (!global.consoleEnabled)
        {
            if (instance_exists(o_floor_target))
            {
                path = -1;
                
                with (o_player)
                    context_target_id = -4;
                
                with (o_floor_target)
                {
                    invisible = true;
                    i_id = -4;
                    target_id = -4;
                }
                
                var col = scr_getcol(arg0, arg1, 3805);
                
                if (col)
                    scr_cursorInteract(col);
                
                col = scr_getcol(arg0, arg1, 5333);
                
                if (col)
                {
                    with (col)
                        event_user(1);
                }
                
                if (ds_list_empty(lock_turn))
                {
                    if (scr_check_keyboard_array(10) || scr_check_keyboard_array(12))
                    {
                        if (is_allow_actions())
                        {
                            col = collision_circle(arg0 + 13, arg1 + 13, 5, o_transitions_door, 0, 0);
                            
                            if (col)
                            {
                                if (scr_tile_distance(5376, col) > 1)
                                    col = -4;
                            }
                            else
                            {
                                with (o_door_parent)
                                {
                                    var _length = array_length(placelist);
                                    var _min_dist = 100000;
                                    
                                    for (var i = 0; i < _length; i += 2)
                                    {
                                        var _xx = x + (placelist[i] * 26);
                                        var _yy = y + (placelist[i + 1] * 26);
                                        var _distance = scr_tile_distance_xy(_xx, _yy, arg0, arg1);
                                        _min_dist = min(_distance, _min_dist);
                                    }
                                    
                                    if (_min_dist == 0)
                                    {
                                        col = id;
                                        break;
                                    }
                                }
                                
                                if (!col)
                                {
                                    col = collision_circle(arg0 + 13, arg1 + 13, 5, o_abstract_stuff, 0, 0);
                                    
                                    if (instance_is(col, 9436))
                                        col = -4;
                                }
                            }
                            
                            if (!col)
                                col = scr_getcol(arg0, arg1, 1915);
                            
                            with (col)
                            {
                                if (image_xscale != 0 && image_yscale != 0)
                                    event_user(0);
                            }
                        }
                    }
                }
                
                if (!col)
                {
                    if (path == -1 && step == 0)
                    {
                        if (!scr_pat_prototype(arg0, arg1, 0, 0))
                        {
                            context_target_id = -4;
                            
                            with (o_floor_target)
                                target_id = -4;
                            
                            scr_player_move(arg0, arg1);
                            
                            with (o_controller)
                                drawpath = false;
                            
                            with (o_floor_target)
                                event_user(2);
                        }
                    }
                }
            }
        }
    }
}
