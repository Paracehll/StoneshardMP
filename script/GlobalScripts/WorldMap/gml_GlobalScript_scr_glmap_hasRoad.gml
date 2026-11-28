function scr_glmap_hasRoad(arg0, arg1)
{
    arg0 = clamp(arg0, 0, global.worldWidth);
    arg1 = clamp(arg1, 0, global.worldHeight);
    return array_get(ds_map_find_value(ds_grid_get(global.terrainGrid, arg0, arg1), "Road"), UnknownEnum.Value_0) != "None";
}

enum UnknownEnum
{
    Value_0
}
