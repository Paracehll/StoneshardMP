function scr_stringInsertLineBreaks(arg0, arg1, arg2 = global.f_dmg, arg3 = 0.5)
{
    if (!(global.language == 3 || global.language == 11))
        return arg0;
    
    arg0 = scr_stringInsertSpaces(arg0, arg1, arg2, arg3);
    var _partsArray = string_split_custom(arg0);
    var _partsArrayLength = array_length(_partsArray);
    var _width = 0;
    var _finalString = "";
    
    for (var _i = 0; _i < _partsArrayLength; _i++)
    {
        var _stringPart = _partsArray[_i];
        
        if (_stringPart == "\n")
        {
            _finalString += "\n";
            _width = 0;
        }
        else
        {
            var _stringPartWidth = scr_stringGetWidth(_stringPart, arg2, arg3);
            
            if ((_width + _stringPartWidth) > arg1)
            {
                _finalString += "\n";
                _width = 0;
            }
            
            _finalString += _stringPart;
            _width += _stringPartWidth;
        }
    }
    
    return _finalString;
}
