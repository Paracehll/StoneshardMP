function DrawRiver(arg0, arg1)
{
    arg0 = clamp(arg0, 0, global.worldWidth - 1);
    arg1 = clamp(arg1, 0, global.worldHeight - 1);
    var imageIndex = scr_glmap_findRiverTile(arg0, arg1);
    var glTile = ds_grid_get(global.terrainGrid, arg0, arg1);
    var isRoad = scr_glmap_hasForest(arg0, arg1);
    var riverSprite = 8367;
    
    if (array_get(ds_map_find_value(glTile, "Water"), UnknownEnum.Value_0) == "River")
        scr_glmap_addSprite(arg0 * 52, arg1 * 52, riverSprite, UnknownEnum.Value_3, imageIndex);
}

enum UnknownEnum
{
    Value_0,
    Value_3 = 3
}
