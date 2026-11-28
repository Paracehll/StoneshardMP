function scr_glmap_hasWater(arg0, arg1)
{
    return array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Water"), UnknownEnum.Value_0) != "None";
}

enum UnknownEnum
{
    Value_0
}
