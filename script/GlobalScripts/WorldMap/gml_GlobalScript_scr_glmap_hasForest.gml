function scr_glmap_hasForest(arg0, arg1)
{
    return ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Forest") > 0;
}
