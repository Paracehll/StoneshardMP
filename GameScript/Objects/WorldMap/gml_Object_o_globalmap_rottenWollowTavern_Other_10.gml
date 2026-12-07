event_inherited();
scr_globaltile_set("Fraction", "RottenWillow", gridX, gridY);
scr_globaltile_set("village_index", 3, gridX, gridY);
var _willow = scr_globalFractionGetVillage("RottenWillow", "RottenWillow");
ds_map_add(_willow, "x", gridX);
ds_map_add(_willow, "y", gridY);
