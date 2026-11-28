function astar_grid_path_mask(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7 = false)
{
    var _grid_ptr = arg0.buff_grid_ptr;
    var _path_ptr = arg0.buff_path_ptr;
    var _grid_mask_ptr = global.astar_type_grid.buffer_pointer;
    var _unit_data_ptr = buffer_get_address(global.astar_type_unit_data);
    var _path_buff = arg0.buff_path;
    var _width = arg0.width;
    var _height = arg0.height;
    var _cell_width = arg0.cell_width;
    var _cell_height = arg0.cell_height;
    var _x = arg2 div _cell_width;
    var _y = arg3 div _cell_height;
    var _goal_x = arg4 div _cell_width;
    var _goal_y = arg5 div _cell_height;
    var _cell_width_half = _cell_width * 0.5;
    var _cell_height_half = _cell_height * 0.5;
    
    if ((_x < arg0.left || _y < arg0.top || _x > ((arg0.left + _width) - 1) || _y > ((arg0.top + _height) - 1)) || (_goal_x < arg0.left || _goal_y < arg0.top || _goal_x > ((arg0.left + _width) - 1) || _goal_y > ((arg0.top + _height) - 1)))
        return false;
    
    var _goal_avoid = ds_grid_get(arg0.grid, _goal_x, _goal_y) == 1000000;
    var _start_finish = _x == _goal_x && _y == _goal_y;
    
    if (_goal_avoid)
        return false;
    
    if (_start_finish)
    {
        path_clear_points(arg1);
        path_add_point(arg1, arg2, arg3, 100);
        path_add_point(arg1, arg4, arg5, 100);
        return true;
    }
    
    astar_dll_buffers_set(_grid_ptr, _path_ptr);
    astar_dll_buffers_mask_set(_grid_mask_ptr, _unit_data_ptr);
    
    if (astar_dll_path_mask_find(_width, _height, _x, _y, _goal_x, _goal_y, 1, 1000000))
    {
        path_clear_points(arg1);
        path_set_kind(arg1, 0);
        path_set_closed(arg1, false);
        path_add_point(arg1, arg2, arg3, 100);
        var _count = buffer_peek(_path_buff, 0, buffer_u32);
        
        while (_count > 2)
        {
            var _offset = (_count - 1) * 2;
            var _px = buffer_peek(_path_buff, _offset * 4, buffer_u32);
            var _py = buffer_peek(_path_buff, (_offset + 1) * 4, buffer_u32);
            _px = (_px * _cell_width) + _cell_width_half;
            _py = (_py * _cell_height) + _cell_height_half;
            path_add_point(arg1, floor(_px), floor(_py), 100);
            _count--;
        }
        
        path_add_point(arg1, arg4, arg5, 100);
        return true;
    }
    else
    {
        var _error = astar_dll_error_get();
        
        switch (_error)
        {
            case 1:
                show_error("Fast Astar grid size error", true);
                break;
            
            case 2:
                show_error("Fast Astar path size error", true);
                break;
            
            case 3:
                show_error("Fast Astar overflow", true);
                break;
        }
    }
    
    return false;
    var width = arg0.width;
    var height = arg0.height;
    var grid = arg0.grid;
    var from_x = arg0.came_from_x;
    var from_y = arg0.came_from_y;
    var so_far = arg0.cost_so_far;
    var queue = arg0.queue;
    _x = floor((arg2 - arg0.left) / arg0.cell_width);
    _goal_x = floor((arg4 - arg0.left) / arg0.cell_width);
    _y = floor((arg3 - arg0.top) / arg0.cell_height);
    _goal_y = floor((arg5 - arg0.top) / arg0.cell_height);
    var start_xx = _x;
    var start_yy = _y;
    var _type_grid = global.astar_type_grid;
    var _unit_data = global.astar_type_unit_data;
    
    if ((_x < arg0.left || _y < arg0.top || _x > ((arg0.left + width) - 1) || _y > ((arg0.top + height) - 1)) || (_goal_x < arg0.left || _goal_y < arg0.top || _goal_x > ((arg0.left + width) - 1) || _goal_y > ((arg0.top + height) - 1)))
        return false;
    
    if (ds_grid_get(grid, _goal_x, _goal_y) == 1000000)
        return false;
    
    ds_grid_clear(from_x, undefined);
    ds_grid_clear(from_y, undefined);
    ds_grid_clear(so_far, -4);
    ds_priority_clear(queue);
    ds_grid_set(from_x, _x, _y, -4);
    ds_grid_set(from_y, _x, _y, -4);
    ds_grid_set(so_far, _x, _y, 0);
    ds_priority_add(queue, [_x, _y], 0);
    
    while (!ds_priority_empty(queue))
    {
        var last = ds_priority_delete_min(queue);
        var cur_x = last[0];
        var cur_y = last[1];
        
        if (cur_x == _goal_x && cur_y == _goal_y)
        {
            path_clear_points(arg1);
            path_set_kind(arg1, 0);
            path_set_closed(arg1, false);
            path_add_point(arg1, arg4, arg5, 100);
            arg0.path_cost = 0;
            var path_x = _goal_x;
            var path_y = _goal_y;
            
            repeat (ds_grid_get(so_far, cur_x, cur_y))
            {
                if (path_x == -4 || path_y == -4)
                    break;
                
                if (path_x != start_xx || path_y != start_yy)
                    path_add_point(arg1, floor((path_x + 0.5) * arg0.cell_width), floor((path_y + 0.5) * arg0.cell_height), 100);
                
                arg0.path_cost += ds_grid_get(grid, path_x, path_y);
                var __x = ds_grid_get(from_x, path_x, path_y);
                var __y = ds_grid_get(from_y, path_x, path_y);
                path_x = __x;
                path_y = __y;
            }
            
            path_delete_point(arg1, 1);
            path_add_point(arg1, arg2, arg3, 100);
            arg0.path_cost += ds_grid_get(grid, start_xx, start_yy);
            path_reverse(arg1);
            return true;
        }
        
        var f1 = (cur_x > 0 && cur_y < (height - 1)) && ds_grid_get(grid, cur_x - 1, cur_y + 1) != 1000000;
        var f2 = cur_y < (height - 1) && ds_grid_get(grid, cur_x, cur_y + 1) != 1000000;
        var f3 = (cur_x < (width - 1) && cur_y < (height - 1)) && ds_grid_get(grid, cur_x + 1, cur_y + 1) != 1000000;
        var f4 = cur_x > 0 && ds_grid_get(grid, cur_x - 1, cur_y) != 1000000;
        var f6 = cur_x < (width - 1) && ds_grid_get(grid, cur_x + 1, cur_y) != 1000000;
        var f7 = (cur_x > 0 && cur_y > 0) && ds_grid_get(grid, cur_x - 1, cur_y - 1) != 1000000;
        var f8 = cur_y > 0 && ds_grid_get(grid, cur_x, cur_y - 1) != 1000000;
        var f9 = (cur_x < (width - 1) && cur_y > 0) && ds_grid_get(grid, cur_x + 1, cur_y - 1) != 1000000;
        
        if (f4)
        {
            var _xx = cur_x - 1;
            var _yy = cur_y;
            var add = 0;
            var _grid_value = ds_grid_get(grid, _xx, _yy);
            _grid_value = astar_type_unit_data_validate(_unit_data, astar_type_get(_type_grid, _xx, _yy), _grid_value);
            var new_cost = ds_grid_get(so_far, cur_x, cur_y) + _grid_value + add;
            
            if (ds_grid_get(so_far, _xx, _yy) == -4 || new_cost < ds_grid_get(so_far, _xx, _yy))
            {
                ds_grid_set(so_far, _xx, _yy, new_cost);
                var priority = new_cost + (abs(_goal_x - _xx) + abs(_goal_y - _yy));
                ds_priority_add(queue, [_xx, _yy], priority);
                ds_grid_set(from_x, _xx, _yy, cur_x);
                ds_grid_set(from_y, _xx, _yy, cur_y);
            }
        }
        
        if (f6)
        {
            var _xx = cur_x + 1;
            var _yy = cur_y;
            var add = 0;
            var _grid_value = ds_grid_get(grid, _xx, _yy);
            _grid_value = astar_type_unit_data_validate(_unit_data, astar_type_get(_type_grid, _xx, _yy), _grid_value);
            var new_cost = ds_grid_get(so_far, cur_x, cur_y) + _grid_value + add;
            
            if (ds_grid_get(so_far, _xx, _yy) == -4 || new_cost < ds_grid_get(so_far, _xx, _yy))
            {
                ds_grid_set(so_far, _xx, _yy, new_cost);
                var priority = new_cost + (abs(_goal_x - _xx) + abs(_goal_y - _yy));
                ds_priority_add(queue, [_xx, _yy], priority);
                ds_grid_set(from_x, _xx, _yy, cur_x);
                ds_grid_set(from_y, _xx, _yy, cur_y);
            }
        }
        
        if (f8)
        {
            var _xx = cur_x;
            var _yy = cur_y - 1;
            var add = 0;
            var new_cost = ds_grid_get(so_far, cur_x, cur_y) + ds_grid_get(grid, _xx, _yy) + add;
            var _grid_value = ds_grid_get(grid, _xx, _yy);
            _grid_value = astar_type_unit_data_validate(_unit_data, astar_type_get(_type_grid, _xx, _yy), _grid_value);
            new_cost = ds_grid_get(so_far, cur_x, cur_y) + _grid_value + add;
            
            if (ds_grid_get(so_far, _xx, _yy) == -4 || new_cost < ds_grid_get(so_far, _xx, _yy))
            {
                ds_grid_set(so_far, _xx, _yy, new_cost);
                var priority = new_cost + (abs(_goal_x - _xx) + abs(_goal_y - _yy));
                ds_priority_add(queue, [_xx, _yy], priority);
                ds_grid_set(from_x, _xx, _yy, cur_x);
                ds_grid_set(from_y, _xx, _yy, cur_y);
            }
        }
        
        if (f2)
        {
            var _xx = cur_x;
            var _yy = cur_y + 1;
            var add = 0;
            var new_cost = ds_grid_get(so_far, cur_x, cur_y) + ds_grid_get(grid, _xx, _yy) + add;
            var _grid_value = ds_grid_get(grid, _xx, _yy);
            _grid_value = astar_type_unit_data_validate(_unit_data, astar_type_get(_type_grid, _xx, _yy), _grid_value);
            new_cost = ds_grid_get(so_far, cur_x, cur_y) + _grid_value + add;
            
            if (ds_grid_get(so_far, _xx, _yy) == -4 || new_cost < ds_grid_get(so_far, _xx, _yy))
            {
                ds_grid_set(so_far, _xx, _yy, new_cost);
                var priority = new_cost + (abs(_goal_x - _xx) + abs(_goal_y - _yy));
                ds_priority_add(queue, [_xx, _yy], priority);
                ds_grid_set(from_x, _xx, _yy, cur_x);
                ds_grid_set(from_y, _xx, _yy, cur_y);
            }
        }
        
        if (arg6)
        {
            if (f1 && f2 && f4)
            {
                var _xx = cur_x - 1;
                var _yy = cur_y + 1;
                var add = 0.4;
                var new_cost = ds_grid_get(so_far, cur_x, cur_y) + ds_grid_get(grid, _xx, _yy) + add;
                var _grid_value = ds_grid_get(grid, _xx, _yy);
                _grid_value = astar_type_unit_data_validate(_unit_data, astar_type_get(_type_grid, _xx, _yy), _grid_value);
                new_cost = ds_grid_get(so_far, cur_x, cur_y) + _grid_value + add;
                
                if (ds_grid_get(so_far, _xx, _yy) == -4 || new_cost < ds_grid_get(so_far, _xx, _yy))
                {
                    ds_grid_set(so_far, _xx, _yy, new_cost);
                    var priority = new_cost + (abs(_goal_x - _xx) + abs(_goal_y - _yy));
                    ds_priority_add(queue, [_xx, _yy], priority);
                    ds_grid_set(from_x, _xx, _yy, cur_x);
                    ds_grid_set(from_y, _xx, _yy, cur_y);
                }
            }
            
            if (f7 && f8 && f4)
            {
                var _xx = cur_x - 1;
                var _yy = cur_y - 1;
                var add = 0.4;
                var new_cost = ds_grid_get(so_far, cur_x, cur_y) + ds_grid_get(grid, _xx, _yy) + add;
                var _grid_value = ds_grid_get(grid, _xx, _yy);
                _grid_value = astar_type_unit_data_validate(_unit_data, astar_type_get(_type_grid, _xx, _yy), _grid_value);
                new_cost = ds_grid_get(so_far, cur_x, cur_y) + _grid_value + add;
                
                if (ds_grid_get(so_far, _xx, _yy) == -4 || new_cost < ds_grid_get(so_far, _xx, _yy))
                {
                    ds_grid_set(so_far, _xx, _yy, new_cost);
                    var priority = new_cost + (abs(_goal_x - _xx) + abs(_goal_y - _yy));
                    ds_priority_add(queue, [_xx, _yy], priority);
                    ds_grid_set(from_x, _xx, _yy, cur_x);
                    ds_grid_set(from_y, _xx, _yy, cur_y);
                }
            }
            
            if (f3 && f2 && f6)
            {
                var _xx = cur_x + 1;
                var _yy = cur_y + 1;
                var add = 0.4;
                var new_cost = ds_grid_get(so_far, cur_x, cur_y) + ds_grid_get(grid, _xx, _yy) + add;
                var _grid_value = ds_grid_get(grid, _xx, _yy);
                _grid_value = astar_type_unit_data_validate(_unit_data, astar_type_get(_type_grid, _xx, _yy), _grid_value);
                new_cost = ds_grid_get(so_far, cur_x, cur_y) + _grid_value + add;
                
                if (ds_grid_get(so_far, _xx, _yy) == -4 || new_cost < ds_grid_get(so_far, _xx, _yy))
                {
                    ds_grid_set(so_far, _xx, _yy, new_cost);
                    var priority = new_cost + (abs(_goal_x - _xx) + abs(_goal_y - _yy));
                    ds_priority_add(queue, [_xx, _yy], priority);
                    ds_grid_set(from_x, _xx, _yy, cur_x);
                    ds_grid_set(from_y, _xx, _yy, cur_y);
                }
            }
            
            if (f9 && f8 && f6)
            {
                var _xx = cur_x + 1;
                var _yy = cur_y - 1;
                var add = 0.4;
                var _grid_value = ds_grid_get(grid, _xx, _yy);
                _grid_value = astar_type_unit_data_validate(_unit_data, astar_type_get(_type_grid, _xx, _yy), _grid_value);
                var new_cost = ds_grid_get(so_far, cur_x, cur_y) + _grid_value + add;
                
                if (ds_grid_get(so_far, _xx, _yy) == -4 || new_cost < ds_grid_get(so_far, _xx, _yy))
                {
                    ds_grid_set(so_far, _xx, _yy, new_cost);
                    var priority = new_cost + (abs(_goal_x - _xx) + abs(_goal_y - _yy));
                    ds_priority_add(queue, [_xx, _yy], priority);
                    ds_grid_set(from_x, _xx, _yy, cur_x);
                    ds_grid_set(from_y, _xx, _yy, cur_y);
                }
            }
        }
    }
    
    return false;
}
