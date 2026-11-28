function scr_enemy_poly_cell_posgrid_check(arg0, arg1, arg2 = false)
{
    if (!is_poly_cell)
        return true;
    
    var _result = true;
    var _placelist = placelist;
    var _count = array_length(_placelist);
    var _posgrid = -1;
    
    with (o_controller)
        _posgrid = posgrid;
    
    if (_posgrid == -1)
        return true;
    
    var _id = -4;
    
    for (var i = 0; i < _count; i += 2)
    {
        var _place_x = arg0 + _placelist[i];
        var _place_y = arg1 + _placelist[i + 1];
        _id = ds_grid_get_ext(_posgrid, _place_x, _place_y);
        
        if (instance_exists(_id) && _id != id)
        {
            if (arg2)
            {
                if (instance_is(_id, 3804))
                {
                    _result = false;
                    break;
                }
            }
            else
            {
                _result = false;
                break;
            }
        }
    }
    
    return _result;
}
