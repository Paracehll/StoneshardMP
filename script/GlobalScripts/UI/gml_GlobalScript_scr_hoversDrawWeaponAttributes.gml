function scr_hoversDrawWeaponAttributes(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = 0.5)
{
    var _attributesArrayLength = array_length(arg5);
    var _attributesArrayLengthCOMP = 0;
    
    if (argument_count >= 8)
        _attributesArrayLengthCOMP = array_length(argument[7]);
    
    var self_comp = 0;
    
    if (argument_count >= 9)
    {
        if (id == argument[8])
            self_comp = 1;
    }
    else
    {
        self_comp = 1;
    }
    
    var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
    var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
    var _space = scr_actionsLogGetSpace();
    var _offsetY = 0;
    var _compDiff = 0;
    var plusCOLOR = make_colour_rgb(114, 222, 142);
    var negCOLOR = make_colour_rgb(172, 60, 81);
    var nutCOLOR = make_colour_rgb(246, 187, 21);
    var _font = draw_get_font();
    
    for (var _i = 0; _i < _attributesArrayLength; _i++)
    {
        var _attributesPartArray = argument5[_i];
        var _attributesPartArrayLength = array_length(_attributesPartArray);
        
        for (var _j = 0; _j < _attributesPartArrayLength; _j += 2)
        {
            _compDiff = _attributesPartArray[_j + 1];
            
            for (var _x = 0; _x < _attributesArrayLengthCOMP; _x++)
            {
                var _attributesPartArrayCOMP = argument[7][_x];
                var _attributesPartArrayLengthCOMP = array_length(_attributesPartArrayCOMP);
                
                for (var _y = 0; _y < _attributesPartArrayLengthCOMP; _y += 2)
                {
                    if (_attributesPartArray[_j] == _attributesPartArrayCOMP[_y])
                        _compDiff = _attributesPartArray[_j + 1] - _attributesPartArrayCOMP[_y + 1];
                }
            }
            
            var _attributeKey = _attributesPartArray[_j];
            var _attributeName = scr_hoversGetAttributeName(_attributeKey);
            var _attributeValue = scr_hoversGetAttributeValue(_attributeKey, _attributesPartArray[_j + 1]);
            var _attributeColor = scr_hoversGetAttributeColor(_attributeKey, _attributeValue, 16777215, make_colour_rgb(197, 92, 92), 16777215);
            var _attributeColorCOMP = scr_hoversGetAttributeColor(_attributeKey, _compDiff, plusCOLOR, negCOLOR);
            
            if (_compDiff == 0)
                _attributeColorCOMP = nutCOLOR;
            
            var _attributeString = scr_hoversGetAttributeString(_attributeKey, _attributeValue);
            var _crashValue = math_round(ds_map_find_value_ext(crash_value_map, _attributeKey, 0));
            
            if (_attributeValue > 0 && _attributeKey == "Rng")
                _attributeString = string_delete(_attributeString, 1, 1);
            
            var plussign = "";
            
            if (_compDiff > 0)
                plussign = "+";
            
            var _secondText = _openRoundBracket + plussign + string(_compDiff) + _closeRoundBracket;
            
            if (self_comp == 1)
                _secondText = "";
            
            scr_drawText(arg0, arg1 + _offsetY, _attributeName, make_colour_rgb(157, 154, 154), 0, 0, global.f_dmg, arg6);
            
            if (_crashValue > 0 && _attributeValue > 0)
            {
                var _crashText = _openRoundBracket + "-" + string(_crashValue) + _space + "֍" + _closeRoundBracket;
                scr_draw_text_doublecolor(arg0 + arg2, arg1 + _offsetY, _attributeString + _space, _crashText, _attributeColor, make_colour_rgb(158, 27, 49), 2, 0, arg6, global.f_dmg, _font, _attributeColorCOMP, _secondText);
            }
            else
            {
                scr_draw_text_doublecolor(arg0 + arg2, arg1 + _offsetY, _attributeString + _space, _secondText, _attributeColor, _attributeColorCOMP, 2, 0, arg6);
            }
            
            _offsetY += arg3;
        }
        
        _offsetY += arg4;
    }
}
