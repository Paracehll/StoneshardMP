function scr_hoversCartPathTextDataDraw(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = 0.5, arg7 = 1)
{
    var _errorText = arg0[0];
    var _parametersTextArray = arg0[1];
    var _parametersTextArrayLength = array_length(_parametersTextArray);
    var _parameterIconSpace = 5 * arg6;
    var _offsetY = 0;
    
    for (var _i = 0; _i < _parametersTextArrayLength; _i += 4)
    {
        var _leftText = _parametersTextArray[_i];
        var _rightText = _parametersTextArray[_i + 1];
        var _rightTextColor = _parametersTextArray[_i + 2];
        var _rightTextIcon = _parametersTextArray[_i + 3];
        var _rightTextIconWidth = 0;
        var _rightTextIconHeight = 0;
        
        if (_rightTextIcon != -1)
        {
            _rightTextIconWidth = sprite_get_width(_rightTextIcon) * arg7;
            _rightTextIconHeight = sprite_get_height(_rightTextIcon) * arg7;
            draw_sprite_ext(_rightTextIcon, 0, (arg1 + arg3) - _rightTextIconWidth, ((arg2 + (arg4 / 2)) - (_rightTextIconHeight / 2)) + _offsetY, arg7, arg7, 0, c_white, 1);
        }
        
        scr_drawText(arg1, arg2 + _offsetY, _leftText, make_colour_rgb(157, 154, 154), 0, 0, global.f_dmg, arg6);
        scr_drawText((arg1 + arg3) - _rightTextIconWidth - _parameterIconSpace, arg2 + _offsetY, _rightText, _rightTextColor, 2, 0, global.f_dmg, arg6);
        _offsetY += arg4;
    }
    
    if (_errorText != "N/A")
    {
        if (_parametersTextArrayLength > 0)
            _offsetY += arg5;
        
        scr_drawText(arg1, arg2 + _offsetY, _errorText, make_colour_rgb(158, 27, 49), 0, 0, global.f_dmg, arg6);
    }
}
