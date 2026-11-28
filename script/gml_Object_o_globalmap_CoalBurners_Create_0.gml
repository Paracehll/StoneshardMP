event_inherited();
isSaveZone(true);
var _terrainMap = ds_grid_get(global.terrainGrid, gridX, gridY);
ds_map_set(_terrainMap, "resources", [15700]);
scr_glmap_addForest(gridX, gridY);
