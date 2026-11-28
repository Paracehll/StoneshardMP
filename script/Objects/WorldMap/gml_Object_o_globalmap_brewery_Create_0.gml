event_inherited();
isSaveZone(false);
var _terrainMap = ds_grid_get(global.terrainGrid, gridX, gridY);
ds_map_set(_terrainMap, "resources", [16558]);
scr_glmap_removeForest(gridX, gridY);
ds_map_set(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY), "SpawnerSettings"), "Influence", 0);
influence = 0;
scr_globaltile_set("Settlement_Restock", 0, gridX, gridY, 1);
