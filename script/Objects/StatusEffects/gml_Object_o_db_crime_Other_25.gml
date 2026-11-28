event_inherited();
var _owner = scr_glmap_getOwnerLocation();
var _faction = scr_globaltile_get("Fraction", _owner.x, _owner.y);
var _crowns = scr_globalFraction(_faction, "Penalty");
var _days = scr_globalFraction(_faction, "Crime Status");
var _space = scr_actionsLogGetSpace();
ds_map_replace(text_map, "fine", string(_crowns) + _space + scr_pluralFormChoose(_crowns, ds_list_find_value(global.other_hover, 56)));
ds_map_replace(text_map, "prison", string(_days) + _space + scr_pluralFormChoose(_days, ds_list_find_value(global.other_hover, 53)));
