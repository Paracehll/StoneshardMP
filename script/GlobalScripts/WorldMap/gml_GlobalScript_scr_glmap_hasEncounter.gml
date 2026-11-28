function scr_glmap_hasEncounter(arg0, arg1)
{
    return ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Type") != "Wild";
}
