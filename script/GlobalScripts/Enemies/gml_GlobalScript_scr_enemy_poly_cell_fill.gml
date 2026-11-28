function scr_enemy_poly_cell_fill(arg0 = -4, arg1 = -4)
{
    if (!is_poly_cell)
        exit;
    
    if (arg0 == -4)
        arg0 = grid_x;
    
    if (arg1 == -4)
        arg1 = grid_y;
    
    scr_enemy_poly_cell_mask_validate();
    var _count = array_length(placelist);
    var _grid = -4;
    
    with (o_controller)
        _grid = newgrid;
    
    if (_grid == -4)
        exit;
    
    for (var i = 0; i < _count; i += 2)
    {
        var _check_x = arg0 + placelist[i];
        var _check_y = arg1 + placelist[i + 1];
        var _validate = false;
        var _is_solid = astar_get_cell(_grid, _check_x, _check_y) == -1;
        
        if (_is_solid)
        {
            with (o_controller)
            {
                with (ds_grid_get_ext(posgrid, _check_x, _check_y))
                {
                    if (object_is_ancestor(object_index, c_stuff_breaking_multitile_units))
                        _is_solid = false;
                }
            }
        }
        
        if (!_is_solid)
        {
            _validate = true;
            scr_collision_add_enemy(_grid, _check_x, _check_y, poly_cell_weight, false);
        }
        
        poly_cell_mask[i div 2] = _validate;
    }
}
