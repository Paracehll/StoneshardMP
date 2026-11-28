function scr_glmap_hasDecor(arg0, arg1)
{
    return ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Decoration") != "N/A";
}
