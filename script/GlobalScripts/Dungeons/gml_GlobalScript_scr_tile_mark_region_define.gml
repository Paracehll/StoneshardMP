function scr_tile_mark_region_define(arg0)
{
    tile_mark_region = [];
    var c = arg0 * 2;
    
    for (var i = 0; i <= c; i++)
    {
        for (var j = 0; j <= c; j++)
            tile_mark_region[i][j] = false;
    }
}
