event_inherited();
var _x = x div 52;
var _y = y div 52;
scr_globaltile_set("mapLocation", __asset_get_index(scr_globaltile_get("room_type", _x, _y)), _x, _y);
scr_glmap_addForest(_x, _y);
