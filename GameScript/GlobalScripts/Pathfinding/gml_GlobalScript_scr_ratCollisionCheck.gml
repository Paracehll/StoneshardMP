function scr_ratCollisionCheck(arg0, arg1)
{
    var _gridCollision = false;
    
    with (o_controller)
    {
        if (astar_get_cell(newgrid, arg0, arg1) == -1)
        {
            var _id = ds_grid_get_ext(posgrid, arg0, arg1);
            
            if (!instance_is(_id, 3804))
                _gridCollision = true;
        }
    }
    
    return _gridCollision || scr_is_ground(arg0 * 26, arg1 * 26) != 1;
}
