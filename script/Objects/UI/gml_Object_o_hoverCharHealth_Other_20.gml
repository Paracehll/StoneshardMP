event_inherited();

with (owner)
{
    var _HP = scr_hoversGetAttributeValue("HP", HP + global.magalomania_value);
    var _threshold = math_round(Health_Threshold);
    var _thresholdPercent = math_round(100 - _threshold);
    var _maxHP = math_round(((max_hp * _threshold) / 100) + global.magalomania_value);
    var _percentHP = math_round((_HP / _maxHP) * 100);
    var _restorationHP = math_round(Health_Restoration + global.magalomania_value);
    var _turns = (_restorationHP == 0) ? 0 : max(0, math_round(100 / _restorationHP));
    other.titlePartLeft = scr_colorTextGetHeader("health") + scr_actionsLogGetSpace();
    other.titlePartRight = string(_percentHP) + "%";
    other.titleColor = (_percentHP >= 50) ? 16777215 : make_colour_rgb(158, 27, 49);
    other.description = scr_colorTextGetHover("health");
    
    if (_thresholdPercent > 0)
        other.description += scr_colorTextGetHover("healthThreshold");
    
    other.description = scr_colorTextStringPlaceholdersReplace(other.description, [_turns, _thresholdPercent]);
}

titleHeight = scr_stringGetHeight(titlePartLeft + titlePartRight, global.f_digits, textScale);
scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(157, 154, 154), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");
contentWidth = minWidth;
contentHeight = titleHeight + lineHeight + descriptionHeight;
