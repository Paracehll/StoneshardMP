if (!instance_exists(target))
{
    instance_destroy();
    exit;
}

if (scr_tile_distance(5376, target) > 1)
{
    var _path = 0;
    
    with (target)
        _path = scr_get_path_mp(id);
    
    if (_path > 0)
    {
        with (o_player)
        {
            force_move = true;
            step = 0;
            scr_turn(path_get_x(_path, 1), path_get_y(_path, 1));
        }
    }
    
    if (path_exists(_path))
        path_delete(_path);
}
