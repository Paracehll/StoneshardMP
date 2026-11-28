event_inherited();
var _injuryNameKey = "o_db_inj" + string(form) + (stability ? "_stabil" : "");
var _injuryMidtextKey = stability ? "o_db_inj_stabil" : "N/A";
var _bodypartNameKey = scr_unit_wound_get_name(target, Body_Part);
scr_buff_atr(_injuryNameKey, _injuryMidtextKey);

if (_bodypartNameKey != "N/A")
{
    actionsLogBodypart = scr_actionsLogGetWord(_bodypartNameKey);
    name += (scr_actionsLogGetSpace() + scr_actionsLogGetSymbol("openRoundBracket") + scr_stringCapitalize(actionsLogBodypart, true) + scr_actionsLogGetSymbol("closeRoundBracket"));
}

var _parentIndex = object_get_parent(object_index);
var _parentName = object_get_name(_parentIndex);
_parentName = string_replace(_parentName, "o_db_", "");
_parentName = string_replace(_parentName, "_stabil", "");
var _bodypartSpriteIndex = scr_unit_wound_get_sprite(target, Body_Part, form);

if (_bodypartSpriteIndex != -1)
    sprite_index = _bodypartSpriteIndex;
