function scr_globaltile_set_filter(arg0, arg1, arg2)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var gTile = ds_grid_get(global.terrainGrid, arg1, arg2);
    ds_map_add(gTile, "Filter", arg0);
}
