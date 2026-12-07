event_inherited();
scr_globaltile_set("village_index", 2, gridX, gridY);
scr_globaltile_set("jail", "r_mannshirecastle00floor", gridX, gridY);
scr_globaltile_set("Fraction", "GrandMagistrate", gridX, gridY);
var _mannshire = scr_globalFractionGetVillage("Mannshire", "GrandMagistrate");
ds_map_add(_mannshire, "x", gridX);
ds_map_add(_mannshire, "y", gridY);
