event_inherited();
var glTile = ds_grid_get(global.terrainGrid, gridX, gridY);
array_set(ds_map_find_value(glTile, "Road"), UnknownEnum.Value_0, "Road");

enum UnknownEnum
{
    Value_0
}
