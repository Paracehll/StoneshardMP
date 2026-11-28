event_inherited();
global.playerGridX = gridX;
global.playerGridY = gridY;
scr_globaltile_set("village_index", 1, gridX, gridY);
scr_globaltile_set("jail", "r_villagehalljail", gridX, gridY);
scr_globaltile_set("Fraction", "GrandMagistrate", gridX, gridY);
var _osbrook = scr_globalFractionGetVillage("Osbrook", "GrandMagistrate");
ds_map_add(_osbrook, "x", gridX);
ds_map_add(_osbrook, "y", gridY);
