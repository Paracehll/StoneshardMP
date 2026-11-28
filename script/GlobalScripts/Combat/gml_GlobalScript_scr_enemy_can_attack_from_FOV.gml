function scr_enemy_can_attack_from_FOV(arg0, arg1 = id, arg2 = false)
{
    if (!instance_exists(arg0))
        return true;
    
    if (!is_player(arg0))
        return true;
    
    if (scr_tile_distance_min(arg0, arg1) == 1)
        return true;
    
    var _vsn = 0;
    
    with (arg0)
        _vsn = currentVSN;
    
    if (scr_tile_distance_min(arg0, arg1, arg2) > _vsn)
        return true;
    
    if (!instance_exists(o_fogrender))
        return true;
    
    var _validate = false;
    var _fogmap = o_fogrender.fogmap;
    var _placelist = arg1.placelist;
    var _count = array_length(_placelist);
    var _grid_x = arg1.grid_x;
    var _grid_y = arg1.grid_y;
    
    if (_count > 2)
    {
        for (var i = 0; i < _count; i += 2)
        {
            var _x = _grid_x + _placelist[i];
            var _y = _grid_y + _placelist[i + 1];
            
            if (ds_grid_get_ext(_fogmap, _x, _y, 0) == 1)
            {
                _validate = true;
                break;
            }
        }
    }
    else
    {
        with (o_fogrender)
            _validate = ds_grid_get_ext(fogmap, arg1.grid_x, arg1.grid_y, 0) == 1;
    }
    
    return _validate;
}
