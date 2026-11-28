function scr_tile_mark_turn()
{
    var _is_under_unit = false;
    var _grid_x = grid_x;
    var _grid_y = grid_y;
    
    with (o_controller)
    {
        var _pos = ds_grid_get_ext(posgrid, _grid_x, _grid_y);
        
        if (instance_exists(_pos))
            _is_under_unit = object_is_ancestor(_pos.object_index, o_unit);
    }
    
    if (!_is_under_unit && is_under_unit)
        tile_grid_marked = false;
    
    is_under_unit = _is_under_unit;
}
