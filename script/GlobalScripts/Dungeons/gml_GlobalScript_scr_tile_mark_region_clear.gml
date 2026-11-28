function scr_tile_mark_region_clear(arg0)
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
            
            if (tile_mark_region[i][j])
                scr_collision_clear(o_controller.newgrid, cx, cy, true, true);
        }
    }
}
