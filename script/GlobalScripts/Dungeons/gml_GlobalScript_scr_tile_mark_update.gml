function scr_tile_mark_update()
{
    if (!tile_grid_marked)
    {
        var _newgrid = -4;
        var _tile_prev = prev_tile_mark;
        
        if (__is_undefined(_tile_prev))
            _tile_prev = -4;
        
        var _tile_prev_exists = instance_exists(_tile_prev);
        
        with (o_controller)
            _newgrid = newgrid;
        
        if (_newgrid == -4)
            exit;
        
        var _x = x div 26;
        var _y = y div 26;
        
        if (astar_get_cell(_newgrid, _x, _y) == -1)
        {
            do_erase = false;
        }
        else
        {
            var _check_tile = _tile_prev;
            var _weight = tile_grid_weight;
            
            while (_check_tile != -4 && instance_exists(_check_tile))
            {
                _weight += _check_tile.tile_grid_weight;
                _check_tile = _check_tile.prev_tile_mark;
            }
            
            scr_collision_add(_newgrid, _x, _y, _weight, false, -1, tilemark_collision_type);
            tile_grid_marked = true;
            do_erase = true;
        }
    }
}
