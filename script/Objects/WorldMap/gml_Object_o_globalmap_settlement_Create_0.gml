event_inherited();
isSaveZone(true);
influence = ds_map_find_value(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY), "SpawnerSettings"), "Influence");
ambushChance = ds_map_find_value(ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY), "SpawnerSettings"), "AmbushChance");
scr_globaltile_set("Settlement_Restock", 48, gridX, gridY, 1);
