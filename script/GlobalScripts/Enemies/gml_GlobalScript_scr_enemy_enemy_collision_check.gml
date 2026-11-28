function scr_enemy_enemy_collision_check()
{
    var _posgrid = o_controller.posgrid;
    var _newgrid = o_controller.newgrid;
    
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            var _cx = grid_x + i;
            var _cy = grid_y + j;
            
            if (i == 0 && j == 0)
                continue;
            
            with (ds_grid_get_ext(_posgrid, _cx, _cy, -4))
            {
                if (object_is(object_index, 3805) && !is_dummy_ancestor)
                {
                    astar_before_avoid = true;
                    scr_collision_add(_newgrid, grid_x, grid_y, 18, false);
                }
            }
        }
    }
}
