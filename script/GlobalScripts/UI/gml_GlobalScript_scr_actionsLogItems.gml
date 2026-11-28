function scr_actionsLogItems(arg0, arg1, arg2)
{
    var _groupedColorsNamesArray = scr_actionsLogGroupColorsStringsArray(arg2);
    var _groupedColorsNamesArrayHeight = array_height_2d(_groupedColorsNamesArray);
    
    if (_groupedColorsNamesArrayHeight == 1)
    {
        scr_actionsLogItem(arg0, arg1, _groupedColorsNamesArray[0][0], _groupedColorsNamesArray[0][1]);
    }
    else
    {
        var _space = scr_actionsLogGetSpace();
        var _delimiter = scr_actionsLogGetSymbol("commaEnum") + _space;
        var _patternStart = scr_actionsLogGetSymbol("colon") + _space;
        var _patternEnd = scr_actionsLogGetSymbol("dot");
        global.actionsLogBuffer = scr_actionsLogArrayPattern(_delimiter, _patternStart, _patternEnd, _groupedColorsNamesArray);
        scr_actionsLog(arg0, arg1);
    }
}
