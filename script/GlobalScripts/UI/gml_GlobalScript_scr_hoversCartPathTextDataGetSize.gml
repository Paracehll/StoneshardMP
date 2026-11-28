function scr_hoversCartPathTextDataGetSize(arg0, arg1, arg2, arg3, arg4 = 0.5, arg5 = 1)
{
    var _errorText = arg0[0];
    var _errorTextWidth = 0;
    var _errorTextHeight = 0;
    var _parametersTextArray = arg0[1];
    var _parametersTextArrayLength = array_length(_parametersTextArray);
    var _parametersTextWidth = 0;
    var _parametersTextHeight = 0;
    var _parameterIconSpace = 5 * arg4;
    var _parameterSpace = 50 * arg4;
    
    if (_errorText != "N/A")
    {
        _errorText = scr_stringInsertLineBreaks(_errorText, arg1, global.f_dmg, arg4);
        _errorTextWidth = scr_stringGetWidthExt(_errorText, arg1, global.f_dmg, arg4);
        _errorTextHeight = scr_stringGetHeightExt(_errorText, arg1, global.f_dmg, arg4);
    }
    
    if (_parametersTextArrayLength > 0)
    {
        for (var _i = 0; _i < _parametersTextArrayLength; _i += 4)
        {
            var _leftText = _parametersTextArray[_i];
            var _leftTextWidth = scr_stringGetWidth(_parametersTextArray[_i], global.f_dmg, arg4);
            var _rightText = _parametersTextArray[_i + 1];
            var _rightTextWidth = scr_stringGetWidth(_parametersTextArray[_i + 1], global.f_dmg, arg4);
            var _rightTextIcon = _parametersTextArray[_i + 3];
            
            if (_rightTextIcon != -1)
                _rightTextWidth += (_parameterIconSpace + (sprite_get_width(_rightTextIcon) * arg5));
            
            _parametersTextWidth = max(_parametersTextWidth, _leftTextWidth + _parameterSpace + _rightTextWidth);
        }
        
        _parametersTextHeight = (_parametersTextArrayLength / 4) * arg2;
        _parametersTextHeight += ((_errorTextHeight == 0) ? 0 : arg3);
    }
    
    return [max(_errorTextWidth, _parametersTextWidth), _errorTextHeight + _parametersTextHeight];
}
