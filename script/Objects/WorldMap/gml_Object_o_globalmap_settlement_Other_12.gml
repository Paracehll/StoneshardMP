var startCoord = new Vector2(gridX, gridY);
var _owner = ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY), "Owner");
var _location = ds_map_find_value(ds_grid_get(global.terrainGrid, gridX, gridY), "Location");
ds_list_add(global.settlementOwnerList, [_owner, _location]);
scr_glmap_setWildernessSettlement(gridX, gridY, influence, 0, _owner);
scr_glmap_setAmbushChance(gridX, gridY, 1, -100);
