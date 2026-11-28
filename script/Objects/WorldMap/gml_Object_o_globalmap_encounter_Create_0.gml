image_speed = 0;
owner = 0;
gridX = clamp((x div 52) - global.border_tl.x, 2, global.worldWidth - 2);
gridY = clamp((y div 52) - global.border_tl.y, 2, global.worldHeight - 2);
preset = -4;
locationName = undefined;
obj = undefined;

isSaveZone = function(arg0)
{
    ds_map_set(ds_grid_get(global.terrainGrid, gridX, gridY), "Savezone", arg0);
};

canRepeat = true;
var glTile = ds_grid_get(global.terrainGrid, gridX, gridY);

if (ds_map_find_value(glTile, "Type") != "Wild")
    scr_glmap_addLocation(gridX, gridY, ds_map_find_value(glTile, "Type"), ds_map_find_value(glTile, "Subtype"), ds_map_find_value(glTile, "Class"), ds_map_find_value(glTile, "Location"));
