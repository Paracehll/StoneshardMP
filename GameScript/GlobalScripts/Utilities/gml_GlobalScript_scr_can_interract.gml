function scr_can_interract()
{
    var _grid_x = grid_x;
    var _grid_y = grid_y;
    var _target_grid_x = argument[0].grid_x;
    var _target_grid_y = argument[0].grid_y;
    
    if (argument_count > 3)
    {
        _grid_x = argument[3];
        _grid_y = argument[4];
        _target_grid_x = argument[5];
        _target_grid_y = argument[6];
    }
    
    if (instance_exists(o_controller))
    {
        if (argument[1] < 2 && argument_count < 4)
            return scr_tile_distance_min(argument[0], id) <= argument[1];
        
        var dx = abs(_grid_x - _target_grid_x);
        var dy = abs(_grid_y - _target_grid_y);
        return dx < (1 + argument[1]) && dy < (1 + argument[1]) && ds_grid_get_line_sum(o_controller.wallgrid, _grid_x, _grid_y, _target_grid_x, _target_grid_y) <= argument[2];
    }
}
