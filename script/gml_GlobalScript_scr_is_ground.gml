function scr_is_ground(arg0, arg1)
{
    var _cellX = arg0 div 26;
    var _cellY = arg1 div 26;
    var _ground = 1;
    
    with (o_controller)
        _ground = ds_grid_get_ext(waterGrid, _cellX, _cellY, 1);
    
    return _ground;
}
