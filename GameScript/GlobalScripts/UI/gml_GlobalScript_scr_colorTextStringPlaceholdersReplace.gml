function scr_colorTextStringPlaceholdersReplace(arg0, arg1, arg2 = "$", arg3 = false)
{
    var _placeholdersCount = string_count(arg2, arg0);
    
    if (arg3)
    {
        var _placeholderLength = string_length(arg2);
        var _placeholderPosition = 0;
        var _stringLength = string_length(arg0);
        var _replacementsOrderArray = array_create(_placeholdersCount, "replacement[orderIndex]");
        var _replacementsOrderArrayLength = array_length(_replacementsOrderArray);
        var _replacementsArrayLength = array_length(arg1);
        
        for (var _i = 0; _i < _placeholdersCount; _i++)
        {
            _placeholderPosition = string_pos_ext(arg2, arg0, _placeholderPosition);
            var _placeholderOrderIndexString = "";
            var _placeholderNumberPositionIndex = _placeholderPosition + _placeholderLength;
            
            while (_placeholderNumberPositionIndex <= _stringLength)
            {
                var _placeholderNumberString = string_char_at(arg0, _placeholderNumberPositionIndex);
                var _placeholderNumberCode = ord(_placeholderNumberString);
                
                if (_placeholderNumberCode >= 48 && _placeholderNumberCode <= 57)
                    _placeholderOrderIndexString += _placeholderNumberString;
                else
                    break;
                
                _placeholderNumberPositionIndex++;
            }
            
            if (_placeholderOrderIndexString == "")
            {
                _replacementsOrderArray[_i] = array_get_ext(arg1, _i, "replacementOutBounds[" + string(_i) + "]");
            }
            else
            {
                var _placeholderOrderIndex = string_to_real(_placeholderOrderIndexString, 0, true) - 1;
                
                if (_placeholderOrderIndex > -1 && _placeholderOrderIndex < _replacementsOrderArrayLength)
                    _replacementsOrderArray[_i] = array_get_ext(arg1, _placeholderOrderIndex, "replacementOrderOutBounds[" + string(_i) + "]");
                
                arg0 = string_delete(arg0, _placeholderPosition + _placeholderLength, _placeholderNumberPositionIndex - _placeholderPosition - _placeholderLength);
            }
            
            _placeholderPosition += (_placeholderLength - 1);
        }
        
        arg1 = _replacementsOrderArray;
    }
    
    for (var _i = 0; _i < _placeholdersCount; _i++)
    {
        var _replacement = array_get_ext(arg1, _i, "replacementOutBounds[" + string(_i) + "]");
        arg0 = string_replace(arg0, arg2, string(_replacement));
    }
    
    return arg0;
}
