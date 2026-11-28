function scr_globalmapTilemapUpdate(arg0, arg1, arg2)
{
    ds_grid_set(arg0, arg1, arg2, ds_grid_get(arg0, arg1, arg2) | 15);
    
    if (arg1 > 0)
        ds_grid_set(arg0, arg1 - 1, arg2, ds_grid_get(arg0, arg1 - 1, arg2) | 10);
    
    if ((arg1 + 1) < global.worldWidth)
        ds_grid_set(arg0, arg1 + 1, arg2, ds_grid_get(arg0, arg1 + 1, arg2) | 5);
    
    if (arg2 > 0)
        ds_grid_set(arg0, arg1, arg2 - 1, ds_grid_get(arg0, arg1, arg2 - 1) | 12);
    
    if ((arg2 + 1) < global.worldHeight)
        ds_grid_set(arg0, arg1, arg2 + 1, ds_grid_get(arg0, arg1, arg2 + 1) | 3);
    
    if (arg1 > 0 && arg2 > 0)
        ds_grid_set(arg0, arg1 - 1, arg2 - 1, ds_grid_get(arg0, arg1 - 1, arg2 - 1) | 8);
    
    if ((arg1 + 1) < global.worldWidth && arg2 > 0)
        ds_grid_set(arg0, arg1 + 1, arg2 - 1, ds_grid_get(arg0, arg1 + 1, arg2 - 1) | 4);
    
    if (arg1 > 0 && (arg2 + 1) < global.worldHeight)
        ds_grid_set(arg0, arg1 - 1, arg2 + 1, ds_grid_get(arg0, arg1 - 1, arg2 + 1) | 2);
    
    if ((arg1 + 1) < global.worldWidth && (arg2 + 1) < global.worldHeight)
        ds_grid_set(arg0, arg1 + 1, arg2 + 1, ds_grid_get(arg0, arg1 + 1, arg2 + 1) | 1);
}
