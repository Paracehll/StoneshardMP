function astar_grid_path_old(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    var width = arg0.width;
    var height = arg0.height;
    var grid = arg0.grid;
    var from_x = arg0.came_from_x;
    var from_y = arg0.came_from_y;
    var so_far = arg0.cost_so_far;
    var queue = arg0.queue;
    var _x = floor((arg2 - arg0.left) / arg0.cell_width);
    var _goal_x = floor((arg4 - arg0.left) / arg0.cell_width);
    var _y = floor((arg3 - arg0.top) / arg0.cell_height);
    var _goal_y = floor((arg5 - arg0.top) / arg0.cell_height);
    
    if (ds_grid_get(grid, _goal_x, _goal_y) == 1000000)
        return false;
    
    var path_key = string(_x) + "/" + string(_y) + "/" + string(_goal_x) + "/" + string(_goal_y);
    
    if (ds_map_exists(global.__astar_cache__, path_key))
    {
        path_clear_points(arg1);
        path_set_kind(arg1, 0);
        path_set_closed(arg1, false);
        path_assign(arg1, path_duplicate(ds_map_find_value(global.__astar_cache__, path_key)));
        return true;
    }
    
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
            var path_x = _goal_x;
            var path_y = _goal_y;
            
            repeat (ds_grid_get(so_far, cur_x, cur_y))
            {
                if (path_x == -4 || path_y == -4)
                    break;
                
                path_add_point(arg1, (path_x + 0.5) * arg0.cell_width, (path_y + 0.5) * arg0.cell_height, 100);
                var __x = ds_grid_get(from_x, path_x, path_y);
                var __y = ds_grid_get(from_y, path_x, path_y);
                path_x = __x;
                path_y = __y;
            }
            
            path_add_point(arg1, arg2, arg3, 100);
            path_reverse(arg1);
            var write_path = path_duplicate(arg1);
            ds_map_set(global.__astar_cache__, path_key, write_path);
            break;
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
            _astar_check_cell(cur_x, cur_y, -1, 0, _goal_x, _goal_y, from_x, from_y, so_far, grid, queue);
        
        if (f6)
            _astar_check_cell(cur_x, cur_y, 1, 0, _goal_x, _goal_y, from_x, from_y, so_far, grid, queue);
        
        if (f8)
            _astar_check_cell(cur_x, cur_y, 0, -1, _goal_x, _goal_y, from_x, from_y, so_far, grid, queue);
        
        if (f2)
            _astar_check_cell(cur_x, cur_y, 0, 1, _goal_x, _goal_y, from_x, from_y, so_far, grid, queue);
        
        if (arg6)
        {
            if (f1 && f2 && f4)
                _astar_check_cell(cur_x, cur_y, -1, 1, _goal_x, _goal_y, from_x, from_y, so_far, grid, queue, true);
            
            if (f7 && f8 && f4)
                _astar_check_cell(cur_x, cur_y, -1, -1, _goal_x, _goal_y, from_x, from_y, so_far, grid, queue, true);
            
            if (f3 && f2 && f6)
                _astar_check_cell(cur_x, cur_y, 1, 1, _goal_x, _goal_y, from_x, from_y, so_far, grid, queue, true);
            
            if (f9 && f8 && f6)
                _astar_check_cell(cur_x, cur_y, 1, -1, _goal_x, _goal_y, from_x, from_y, so_far, grid, queue, true);
        }
    }
}
