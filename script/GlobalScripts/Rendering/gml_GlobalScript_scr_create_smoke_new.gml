function scr_create_smoke_new(arg0, arg1 = 5376, arg2 = 25, arg3 = -4)
{
    if (arg3 == -4)
        arg3 = {};
    
    var _smoke_array = [];
    var _smoke_pos_array = [];
    var _start_x = x div 26;
    var _start_y = y div 26;
    var _room_width = room_width div 26;
    var _room_height = room_height div 26;
    var _e = 0;
    var _queue = ds_queue_create();
    var _markgrid = o_controller.markgrid;
    var _first_force = true;
    var _smoke_id = global.__smoke_id;
    global.__smoke_id++;
    ds_queue_enqueue(_queue, [_start_x, _start_y]);
    
    while (true)
    {
        if (ds_queue_size(_queue) == 0 || arg2 < 1)
            break;
        
        if (_e > 1000)
        {
            show_error_message("smoke flood error", "");
            break;
        }
        
        var _last = ds_queue_dequeue(_queue);
        var _cx = _last[0];
        var _cy = _last[1];
        var _rx = (_cx * 26) + 13;
        var _ry = (_cy * 26) + 13;
        var _smoke_array_validate = true;
        var _smoke_array_count = array_length(_smoke_pos_array);
        
        for (var i = 0; i < _smoke_array_count; i++)
        {
            var _pos = _smoke_pos_array[i];
            
            if (_cx == _pos[0] && _cy == _pos[1])
            {
                _smoke_array_validate = false;
                break;
            }
        }
        
        var _outside = _cx < 0 || _cy < 0 || _cx >= _room_width || _cy >= _room_height;
        var _losgrid_validate = ds_grid_get_ext(o_controller.wallgrid, _cx, _cy);
        var _prev_smoke_add = false;
        var _prev_smoke = -4;
        
        if (((position_meeting(_rx, _ry, o_wall_parent) && scr_pat_prototype(_rx, _ry, 0, 0)) || !_smoke_array_validate || _losgrid_validate) || _outside)
        {
            if (!_outside)
            {
                _prev_smoke = ds_grid_get(_markgrid, _cx, _cy);
                _prev_smoke_add = instance_exists(_prev_smoke);
                
                if (_prev_smoke_add)
                    _prev_smoke_add = object_is_ancestor(_prev_smoke.object_index, c_skill_aura_smoke);
                
                if (_prev_smoke_add)
                    _prev_smoke_add = _prev_smoke.smoke_id != _smoke_id;
            }
            
            if (!_prev_smoke_add && (!_first_force || _outside))
                continue;
        }
        
        var _distance = point_distance(_start_x, _start_y, _cx, _cy) - 0.5;
        _distance = math_round(_distance);
        
        if (_prev_smoke_add)
        {
            _prev_smoke.duration = 10 + _distance + irandom_range(0, 2);
            array_push(_smoke_array, _prev_smoke);
            array_push(_smoke_pos_array, [_prev_smoke.x div 26, _prev_smoke.y div 26]);
            arg2--;
        }
        else
        {
            with (instance_create_depth(_rx, _ry, 0, arg0))
            {
                owner = arg1;
                duration += irandom_range(0, 2);
                activation_duration = _distance + 1;
                
                if (activation_duration == 0)
                    event_user(0);
                
                smoke_id = _smoke_id;
                array_push(_smoke_array, id);
                array_push(_smoke_pos_array, [x div 26, y div 26]);
                arg2--;
            }
        }
        
        if (_cx > 1)
            ds_queue_enqueue(_queue, [_cx - 1, _cy]);
        
        if (_cy > 1)
            ds_queue_enqueue(_queue, [_cx, _cy - 1]);
        
        if (_cx < (_room_width - 2))
            ds_queue_enqueue(_queue, [_cx + 1, _cy]);
        
        if (_cy < (_room_height - 2))
            ds_queue_enqueue(_queue, [_cx, _cy + 1]);
        
        _first_force = false;
    }
    
    ds_queue_destroy(_queue);
    return _smoke_array;
}

global.__smoke_id = 0;
