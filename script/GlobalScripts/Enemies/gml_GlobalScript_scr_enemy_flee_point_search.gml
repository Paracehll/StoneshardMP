function scr_enemy_flee_point_search(arg0, arg1)
{
    arg0 = clamp(arg0, 26, (room_width - 52) + 13);
    arg1 = clamp(arg1, 26, (room_height - 52) + 13);
    var _from_x = (grid_x * 26) + 13;
    var _from_y = (grid_y * 26) + 13;
    var _astar_grid = o_controller.newgrid;
    var _weight = astar_get_weight(_astar_grid, grid_x, grid_y);
    var _cx = arg0;
    var _cy = arg1;
    var _e = 0;
    var _dist = 0;
    var _accept = false;
    scr_collision_add(_astar_grid, grid_x, grid_y, 2, false, -4);
    
    while (true)
    {
        if (scrIsPossiblePath(_from_x, _from_y, _cx, _cy, false) && scr_is_ground(_cx, _cy) != -1)
        {
            _accept = true;
            break;
        }
        else
        {
            _cx = lerp(_from_x, _cx, 0.5);
            _cy = lerp(_from_y, _cy, 0.5);
        }
        
        _dist = scr_tile_distance_xy(_from_x, _from_y, _cx, _cy, false);
        _e++;
        
        if (_e >= 20 || _dist <= 2)
            break;
    }
    
    scr_collision_add(_astar_grid, grid_x, grid_y, _weight, false, -4);
    
    if ((_cx div 26) == grid_x && (_cy div 26) == grid_y)
        _accept = false;
    
    return [_cx, _cy, _accept];
}
