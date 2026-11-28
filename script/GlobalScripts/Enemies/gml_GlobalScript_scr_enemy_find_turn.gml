function scr_enemy_find_turn(arg0, arg1)
{
    var _path = path_add();
    var _x = arg0;
    var _y = arg1;
    var _access = mp_grid_path(o_controller.cleangrid, _path, x, y, _x, _y, 1);
    
    if (_access)
    {
        _x = path_get_point_x(_path, 1);
        _y = path_get_point_y(_path, 1);
    }
    
    if (path_exists(_path))
        path_delete(_path);
    
    return [_x, _y];
}
