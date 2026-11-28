function scr_instance_nearest()
{
    var _x = argument[0];
    var _y = argument[1];
    var _object = argument[2];
    var _max = 90000;
    var _id = -4;
    var _path = path_add();
    
    with (_object)
    {
        if (other.id != id)
        {
            if (owner != other.owner)
            {
                if (astar_grid_path(o_controller.newgrid, _path, x + 13, y + 13, other.x + 13, other.y + 13, 0))
                {
                    var _dist = path_get_length(_path);
                    
                    if (_dist < _max)
                    {
                        _max = _dist;
                        _id = id;
                    }
                }
            }
        }
    }
    
    path_delete(_path);
    return _id;
}
