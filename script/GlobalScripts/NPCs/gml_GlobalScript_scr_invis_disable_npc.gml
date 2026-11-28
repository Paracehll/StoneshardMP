function scr_invis_disable_npc(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_scr_invis_disable_npc"))
    {
        if (global.__smh_scr_invis_disable_npc)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_invis_disable_npc", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg0 == undefined)
        arg0 = true;
    
    if (arg1 == undefined)
        arg1 = -4;
    
    if (arg2 == undefined)
        arg2 = -4;
    
    var _time = time_period - 1;
    
    if (_time < 0)
        _time = 3;
    
    var _target_array_size = array_length(target_array);
    var _x, _y;
    
    if (_target_array_size > 0 && arg1 == -4)
    {
        if (arg2 == -4)
        {
            arg2 = target_array[_time];
            var _previous_floor = ds_list_find_value(myfloor_list, _time);
            
            if (!instance_exists(arg2) || (arg2.image_index != 1 || arg2.target_tag != _previous_floor))
            {
                var _isFound = false;
                
                for (var i = 0; i < _target_array_size; i++)
                {
                    var _posible_target = target_array[i];
                    
                    if (instance_exists(_posible_target))
                    {
                        if (_posible_target.image_index == 1 && _posible_target.target_tag == _previous_floor)
                        {
                            arg2 = _posible_target;
                            _isFound = true;
                            break;
                        }
                    }
                }
                
                if (!_isFound)
                {
                    var _floor = string_char_at(_previous_floor, 1);
                    
                    for (var i = 0; i < _target_array_size; i++)
                    {
                        var _posible_target = target_array[i];
                        
                        if (instance_exists(_posible_target))
                        {
                            if (_posible_target.image_index == 1 && string_char_at(_posible_target.target_tag, 1) == _floor)
                            {
                                arg2 = _posible_target;
                                _isFound = true;
                                break;
                            }
                        }
                    }
                }
                
                if (!_isFound)
                {
                    for (var i = 0; i < _target_array_size; i++)
                    {
                        var _posible_target = target_array[i];
                        
                        if (instance_exists(_posible_target))
                        {
                            if (_posible_target.image_index == 1)
                            {
                                arg2 = _posible_target;
                                break;
                            }
                        }
                    }
                }
            }
        }
        
        if (instance_exists(arg2))
        {
            _x = scr_round_cell(arg2.x) + 13;
            _y = scr_round_cell(arg2.y) + 13;
            
            if (scr_pat_prototype(_x, _y, 0, 0))
            {
                var mass = scr_free_tile_array(arg2.start_x, arg2.start_y, 1);
                
                if (!is_array(mass))
                    return 0;
                
                _x = arg2.start_x + mass[0] + 13;
                _y = arg2.start_y + mass[1] + 13;
            }
        }
        else
        {
            show_message_async(object_get_name(object_index));
        }
    }
    else if (arg1 == -4)
    {
        _x = xstart;
        _y = ystart;
    }
    else
    {
        _x = arg1[0];
        _y = arg1[1];
    }
    
    if (!scr_pat_prototype(_x, _y, 0, 0))
    {
        scr_unitRenderHiddenUpdate(id, false);
        scr_collision_clear(o_controller.newgrid, x / 26, y / 26);
        xx = _x;
        yy = _y;
        y = yy;
        x = xx;
        draw_y = y;
        draw_x = x;
        grid_x = x div 26;
        grid_y = y div 26;
        state = "idle";
        scr_enemy_fog_visible_update(id);
        scr_update_FSM_NPC();
        
        if (arg0)
        {
            scr_timezone_behaviour_npc(time_period);
            scr_update_FSM_NPC();
        }
        
        scr_collision_add_enemy(o_controller.newgrid, x / 26, y / 26);
    }
}
