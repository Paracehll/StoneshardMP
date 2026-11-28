function scr_actionsLogGetAttributesDamages(arg0, arg1)
{
    var _damagesArrayLength = array_length(arg1);
    var _colorsNamesArray = false;
    var _colorsNamesArrayIndex = 0;
    
    if (arg0 > 0)
    {
        var _space = scr_actionsLogGetSpace();
        var _delimiter = scr_actionsLogGetSymbol("commaEnum") + _space;
        var _patternStart = _space + scr_actionsLogGetSymbol("openRoundBracket");
        var _patternEnd = scr_actionsLogGetSymbol("closeRoundBracket") + scr_actionsLogGetSymbol("dot");
        
        for (var _i = 0; _i < _damagesArrayLength; _i += 2)
        {
            var _damageValue = arg1[_i];
            var _damageKey = arg1[_i + 1];
            
            if (_damageValue > 0)
            {
                _colorsNamesArray[_colorsNamesArrayIndex][0] = scr_actionsLogGetDamageColorTag(_damageKey);
                _colorsNamesArray[_colorsNamesArrayIndex][1] = string(_damageValue) + _space + scr_actionsLogGetDamage(_damageKey);
                _colorsNamesArrayIndex++;
            }
        }
        
        global.actionsLogBuffer = scr_actionsLogArrayPattern(_delimiter, _patternStart, _patternEnd, _colorsNamesArray);
    }
}
