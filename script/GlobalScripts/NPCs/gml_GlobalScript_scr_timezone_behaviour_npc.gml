function scr_timezone_behaviour_npc(arg0)
{
    if (state == "move_to_player")
    {
        return state;
    }
    else if (state == "move_to_exit")
    {
        return state;
    }
    else if (instance_exists(o_db_crime) && !scr_villagePanicGet())
    {
        state = "idle";
        return state;
    }
    
    var _state = state;
    var _target_array_size = array_length(target_array);
    
    if (_target_array_size > 0)
    {
        var targ = target_array[arg0];
        var _globalData = scr_npc_get_global_data(id_name, village_xy[0], village_xy[1]);
        
        if (_globalData != -4)
        {
            var _next_floor = scr_npc_get_global_info("next_floor", _globalData);
            
            if (scr_npc_get_global_info("current_floor", _globalData) != _next_floor)
            {
                if (targ.target_tag != _next_floor)
                {
                    for (var i = 0; i < _target_array_size; i++)
                    {
                        if (instance_exists(target_array[i]))
                        {
                            if (target_array[i].target_tag == _next_floor)
                            {
                                targ = target_array[i];
                                break;
                            }
                        }
                    }
                }
                
                state_kd = 0;
            }
        }
        
        if (state == "talk" && state_kd)
            return state;
        
        if (!instance_exists(targ))
            return state;
        
        if (scr_tile_distance(id, targ) > 0 && scr_tile_distance_xy(xx, yy, targ.start_x, targ.start_y) > 0)
        {
            if (targ != previous_target || (state == "idle" && scr_tile_distance(id, targ) > 2))
            {
                if (state == "work" || state == "talk")
                {
                    event_user(7);
                    state = "idle";
                }
                else
                {
                    state = "move_to_work";
                }
            }
        }
        else
        {
            previous_target = targ;
            
            if (targ.is_transit)
            {
                if (state != "transition")
                    new_room_turns = 0;
                
                state = "transition";
            }
            else if (state != "move_to_player")
            {
                state = "work";
                is_rest = targ.is_rest;
            }
        }
        
        move_target = targ;
        
        if (image_yscale == 0)
            state = "transition";
    }
    else
    {
        state = _state;
    }
    
    if (state != "work")
        is_rest = false;
    
    return state;
}
