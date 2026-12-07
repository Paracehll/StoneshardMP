function scr_colorTextStringInsertLineBreaks(arg0, arg1, arg2, arg3)
{
    arg0 = scr_stringInsertSpaces(arg0, arg1, arg3, arg2);
    var _finalString = "";
    var _offsetX = 0;
    var _splitStringArray = string_split_custom(arg0);
    var _splitStringArrayLength = array_length(_splitStringArray);
    var _space = scr_actionsLogGetSpace();
    var _spaceWidth = scr_stringGetWidth(_space, arg3, arg2);
    
    for (var _i = 0; _i < _splitStringArrayLength; _i++)
    {
        var _splitString = _splitStringArray[_i];
        var _splitStringWithoutPattern = scr_colorTextStringRemovePattern(_splitString);
        var _splitTextWidth = scr_stringGetWidth(_splitStringWithoutPattern, arg3, arg2);
        
        if (_offsetX > 0)
            _splitTextWidth += _spaceWidth;
        
        if ((_offsetX + _splitTextWidth) <= arg1)
        {
            if (_offsetX > 0)
                _finalString += _space;
            
            _finalString += _splitString;
            _offsetX += _splitTextWidth;
        }
        else
        {
            _finalString += ("\n" + _splitString);
            _offsetX = _splitTextWidth;
        }
    }
    
    return _finalString;
}
