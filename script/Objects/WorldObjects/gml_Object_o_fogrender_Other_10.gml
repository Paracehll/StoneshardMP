if (!visible)
    exit;

if (global.fog)
{
    if (instance_exists(o_player))
    {
        grid_x = o_player.grid_x;
        grid_y = o_player.grid_y;
    }
    
    ds_grid_set(fogTiles, grid_x, grid_y, 0);
    fogTilesOpen(drawFogTiles);
    fogUpperRedraw();
}
