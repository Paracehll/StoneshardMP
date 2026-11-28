var _space = scr_actionsLogGetSpace();
var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
var _nameKey = scr_GetMobParametrString("name");
name = ds_map_find_value_ext(global.enemy_name, _nameKey, "N/A") + _space + _openRoundBracket + string_lower(ds_list_find_value(global.inv_text, 12)) + _closeRoundBracket;
