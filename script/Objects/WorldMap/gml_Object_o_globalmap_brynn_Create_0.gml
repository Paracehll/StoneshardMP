event_inherited();
image_speed = 0;
global.brynn_x = gridX;
global.brynn_y = gridY;
var _brynn = scr_globalFractionGetVillage("Brynn", "GrandMagistrate");
ds_map_add(_brynn, "x", gridX);
ds_map_add(_brynn, "y", gridY);
scr_globaltile_set("Settlement_Restock", 24, gridX, gridY, 1);
