function scr_stringInsertSpaces(arg0, arg1, arg2 = global.f_dmg, arg3 = 0.5)
{
    if (!(global.language == 3 || global.language == 11))
        return arg0;
    
    var _stringPartsArray = string_split_custom(arg0, "\n", true);
    var _stringPartsArrayLength = array_length(_stringPartsArray);
    var _finalString = "";
    
    for (var _i = 0; _i < _stringPartsArrayLength; _i++)
    {
        var _stringPart = _stringPartsArray[_i];
        
        if (_stringPart == "\n")
        {
            if (_i != 0)
                _finalString += " ";
            
            _finalString += "\n";
            
            if ((_i + 1) != _stringPartsArrayLength)
                _finalString += " ";
        }
        else
        {
            var _stringPartLength = string_length(_stringPart);
            var _char = "";
            var _charPrevious = "";
            var _charNumber = false;
            var _charLineStartExclusive = false;
            var _charLineEndExclusive = false;
            var _charNumberPrevious = false;
            var _charLineStartExclusivePrevious = false;
            var _charLineEndExclusivePrevious = false;
            var _j = 1;
            
            while (_j <= _stringPartLength)
            {
                _char = string_char_at(_stringPart, _j);
                
                if (_char == "~")
                {
                    _finalString += _char;
                    _j++;
                    
                    while (_j <= _stringPartLength)
                    {
                        _char = string_char_at(_stringPart, _j);
                        _finalString += _char;
                        _j++;
                        
                        if (_char == "~")
                            break;
                    }
                    
                    continue;
                }
                
                _charNumber = string_pos(_char, global.charsNumber) > 0;
                _charLineStartExclusive = string_pos(_char, global.charsLineStartExclusives) > 0;
                _charLineEndExclusive = string_pos(_char, global.charsLineEndExclusives) > 0;
                
                if (_charNumber)
                {
                    if (_j != 1)
                        _finalString += " ";
                    
                    _finalString += _char;
                    _j++;
                    
                    while (_j <= _stringPartLength)
                    {
                        _char = string_char_at(_stringPart, _j);
                        
                        if (_char == "." || _char == "%" || string_pos(_char, global.charsNumber) > 0)
                        {
                            _finalString += _char;
                            _j++;
                        }
                        else
                        {
                            break;
                        }
                    }
                }
                else if (_charLineStartExclusive)
                {
                    _finalString += _char;
                    _j++;
                }
                else if (_charLineEndExclusive)
                {
                    if (_j != 1 && !_charLineEndExclusivePrevious)
                        _finalString += " ";
                    
                    _finalString += _char;
                    _j++;
                }
                else
                {
                    if (_j != 1 && !_charLineEndExclusivePrevious)
                        _finalString += " ";
                    
                    _finalString += _char;
                    _j++;
                }
                
                _charPrevious = _char;
                _charNumberPrevious = _charNumber;
                _charLineStartExclusivePrevious = _charLineStartExclusive;
                _charLineEndExclusivePrevious = _charLineEndExclusive;
            }
        }
    }
    
    return _finalString;
}
