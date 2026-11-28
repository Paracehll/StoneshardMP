if (target != -4)
{
    if (instance_exists(target))
    {
        target.target_id = target;
        var _in_grid;
        
        if (is_trap_avoid)
        {
            _in_grid = target.in_grid;
            target.in_grid = false;
        }
        
        var _path = scr_get_path_mp(target);
        
        if (is_trap_avoid)
            target.in_grid = _in_grid;
        
        if (path_exists(_path))
        {
            scr_player_move(path_get_x(_path, 1), path_get_y(_path, 1));
            path_delete(_path);
        }
    }
}

instance_destroy();
