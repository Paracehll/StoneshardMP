function scr_tile_mark_region_update(arg0)
{
    var _x = x div 26;
    var _y = y div 26;
    var c = arg0 * 2;
    
    for (var i = 0; i <= c; i++)
    {
        for (var j = 0; j <= c; j++)
        {
            var cx = (_x + i) - arg0;
            var cy = (_y + j) - arg0;
            
            if (astar_get_cell(o_controller.newgrid, cx, cy) == -1)
            {
                tile_mark_region[i][j] = false;
            }
            else
            {
                scr_collision_add(o_controller.newgrid, cx, cy, tile_grid_weight, false, -1, tilemark_collision_type);
                tile_mark_region[i][j] = true;
            }
        }
    }
}
