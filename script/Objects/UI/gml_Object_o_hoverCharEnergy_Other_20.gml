event_inherited();

with (owner)
{
    var _MP = scr_hoversGetAttributeValue("MP", MP + global.magalomania_value);
    var _threshold = math_round(Max_Energy_Threshold);
    var _thresholdPercent = math_round(100 - _threshold);
    var _maxMP = math_round(((max_mp * _threshold) / 100) + global.magalomania_value);
    var _percentMP = math_round((_MP / _maxMP) * 100);
    var _restorationMP = math_round(MP_Restoration + global.magalomania_value);
    var _turns = (_restorationMP == 0) ? 0 : max(0, math_round(100 / _restorationMP));
    other.titlePartLeft = scr_colorTextGetHeader("energy") + scr_actionsLogGetSpace();
    other.titlePartRight = string(_percentMP) + "%";
    other.titleColor = (_percentMP >= 50) ? 16777215 : make_colour_rgb(158, 27, 49);
    other.description = scr_colorTextGetHover("energy");
    
    if (_thresholdPercent > 0)
        other.description += scr_colorTextGetHover("energyThreshold");
    
    other.description = scr_colorTextStringPlaceholdersReplace(other.description, [_turns, _thresholdPercent]);
}

titleHeight = scr_stringGetHeight(titlePartLeft + titlePartRight, global.f_digits, textScale);
scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(157, 154, 154), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");
contentWidth = minWidth;
contentHeight = titleHeight + lineHeight + descriptionHeight;
