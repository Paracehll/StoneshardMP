function scr_enemy_poly_cell_astar_check(arg0, arg1)
{
    if (!is_poly_cell)
        return true;
    
    var _result = true;
    var _placelist = placelist;
    var _count = array_length(_placelist);
    var _astargrid = -1;
    
    with (o_controller)
        _astargrid = newgrid;
    
    if (_astargrid == -1)
        return true;
    
    var _collision = 0;
    
    for (var i = 0; i < _count; i += 2)
    {
        var _place_x = arg0 + _placelist[i];
        var _place_y = arg1 + _placelist[i + 1];
        _collision = astar_get_cell(_astargrid, _place_x, _place_y, false);
        
        if (_collision == -1)
            _result = false;
    }
    
    return _result;
}
