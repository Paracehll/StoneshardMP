function scr_enemy_poly_cell_clear(arg0 = -4, arg1 = -4)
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
    
    global.poly_cell_collision_clear_enable = false;
    
    for (var i = 0; i < _count; i += 2)
    {
        var _check_x = arg0 + placelist[i];
        var _check_y = arg1 + placelist[i + 1];
        
        if (poly_cell_mask[i div 2])
            scr_collision_clear(_grid, _check_x, _check_y);
    }
    
    global.poly_cell_collision_clear_enable = true;
}
