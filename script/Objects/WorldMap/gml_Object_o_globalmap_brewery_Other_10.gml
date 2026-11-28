event_inherited();
ds_map_set(ds_grid_get(global.terrainGrid, gridX, gridY), "Fraction", "OakenBrewery");
scr_globaltile_set("Fraction", "OakenBrewery", gridX, gridY);
var _oaken = scr_globalFractionGetVillage("OsbrookBrewery", "OakenBrewery");
ds_map_add(_oaken, "x", gridX);
ds_map_add(_oaken, "y", gridY);
