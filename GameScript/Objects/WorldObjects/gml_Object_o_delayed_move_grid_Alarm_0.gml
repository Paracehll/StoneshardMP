if (target != -4)
{
    if (instance_exists(target))
    {
        var path;
        
        with (target)
            path = scr_get_path_mp(id);
        
        if (path > 0)
            scr_player_move(path_get_x(path, 1), path_get_y(path, 1));
        
        if (path_exists(path))
            path_delete(path);
    }
}

instance_destroy();
