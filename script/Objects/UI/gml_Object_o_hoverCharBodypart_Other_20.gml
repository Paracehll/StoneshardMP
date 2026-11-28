event_inherited();

with (owner)
{
    other.titlePartLeft = string(math_round(currentValue)) + "%" + scr_actionsLogGetSpace();
    other.titlePartRight = scr_colorTextGetHeader("condition");
    other.titleColor = (math_round(currentValue) >= 50) ? 16777215 : make_colour_rgb(158, 27, 49);
    other.description = "";
    var _thresholdPercent = 0;
    var _arrayK = scr_Health_Threshold_adaptability();
    
    if (keyMap == "head" || keyMap == "tors")
        _thresholdPercent = _arrayK[0] * (100 - currentValue);
    else
        _thresholdPercent = _arrayK[1] * (100 - currentValue);
    
    _thresholdPercent = math_round(_thresholdPercent);
    var _healthy = !injury && !bleeding && !leech;
    
    if (_healthy && !_thresholdPercent)
    {
        other.description += scr_colorTextGetHover("bodyPartNormal");
    }
    else
    {
        if (!_healthy)
        {
            var _space = scr_actionsLogGetSpace();
            other.description += (scr_colorTextGetHover("bodyPartWounded") + _space);
            
            if (injury)
            {
                if (form == 1)
                    other.description += scr_colorTextGetWord("wounded");
                else if (form == 2)
                    other.description += scr_colorTextGetWord("injured");
                else if (form == 3)
                    other.description += scr_colorTextGetWord("maimed");
                
                if (stability)
                {
                    var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
                    var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
                    other.description += (_space + _openRoundBracket + scr_colorTextGetWord("stabilized") + _closeRoundBracket);
                }
                
                if (bleeding || leech)
                    other.description += (_space + scr_colorTextGetWord("and") + _space);
            }
            
            if (bleeding)
                other.description += scr_colorTextGetAction("bleeding");
            
            if (leech)
                other.description += scr_colorTextGetAction("hirudoterapia");
            
            other.description += scr_actionsLogGetSymbol("dot");
        }
        
        if (_thresholdPercent)
        {
            if (!_healthy)
                other.description += "\n\n";
            
            other.description += scr_colorTextStringPlaceholdersReplace(scr_colorTextGetHover("bodyPartThreshold"), [_thresholdPercent]);
        }
    }
}

titleHeight = scr_stringGetHeight(titlePartLeft + titlePartRight, global.f_digits, textScale);
scr_colorTextCreate(descriptionTextMap, description, make_colour_rgb(149, 121, 106), minWidth, textScale);
descriptionHeight = ds_map_find_value(descriptionTextMap, "height");
contentWidth = minWidth;
contentHeight = titleHeight + lineHeight + descriptionHeight;
