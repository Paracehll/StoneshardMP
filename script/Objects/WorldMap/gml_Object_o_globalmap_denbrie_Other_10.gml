event_inherited();
scr_globaltile_set("village_index", 5, gridX, gridY);
scr_globaltile_set("jail", "r_Denbrie_ChurchJail", gridX, gridY);
scr_globaltile_set("Fraction", "GrandMagistrate", gridX, gridY);
scr_globaltile_set("Settlement_Restock", 72, gridX, gridY, 1);
var _denbrie = scr_globalFractionGetVillage("Denbrie", "GrandMagistrate");
ds_map_add(_denbrie, "x", gridX);
ds_map_add(_denbrie, "y", gridY);
