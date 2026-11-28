var _x = x div 52;
var _y = y div 52;
image_index = scr_glmap_getUniqueSprite(sprite_index);
var newCoord = scr_glmap_getRandomPosition(_x, _y, 3, scr_glmap_createFilter(-3, 0, 2));
array_set(ds_map_find_value(ds_grid_get(global.terrainGrid, newCoord.x, newCoord.y), "Water"), UnknownEnum.Value_0, "Lake");
ds_map_set(ds_grid_get(global.terrainGrid, newCoord.x, newCoord.y), "room_type", room_get_name(ds_unique_object_get("lakeArray")));
var gridX = newCoord.x * 52;
var gridY = newCoord.y * 52;
scr_glmap_addSprite(gridX, gridY, sprite_index, UnknownEnum.Value_3, image_index);
event_inherited();

enum UnknownEnum
{
    Value_0,
    Value_3 = 3
}
