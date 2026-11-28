function scr_enemy_poly_cell_posgrid_clear(arg0, arg1)
{
    if (!is_poly_cell)
        exit;
    
    var _placelist = placelist;
    var _count = array_length(_placelist);
    var _posgrid = -1;
    
    with (o_controller)
        _posgrid = posgrid;
    
    if (_posgrid == -1)
        exit;
    
    var _id = -4;
    
    for (var i = 0; i < _count; i += 2)
    {
        var _fill_x = arg0 + _placelist[i];
        var _fill_y = arg1 + _placelist[i + 1];
        _id = ds_grid_get_ext(_posgrid, _fill_x, _fill_y);
        
        if (_id == id)
            ds_grid_set_ext(_posgrid, _fill_x, _fill_y, -4);
    }
}
