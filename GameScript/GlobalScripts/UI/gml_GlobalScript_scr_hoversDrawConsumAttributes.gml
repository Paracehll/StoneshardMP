function scr_hoversDrawConsumAttributes(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = 0, arg7 = 0.5)
{
    var _attributesArrayLength = array_length(arg5);
    var _attributesDurationString = "N/A";
    var _offsetY = 0;
    
    if (arg6 > 0)
    {
        var _space = scr_actionsLogGetSpace();
        var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
        var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
        _attributesDurationString = _space + _openRoundBracket + string(arg6) + _space + ds_list_find_value(global.other_hover, 57) + _closeRoundBracket;
    }
    
    for (var _i = 0; _i < _attributesArrayLength; _i++)
    {
        var _attributesPartArray = arg5[_i];
        var _attributesPartArrayLength = array_length(_attributesPartArray);
        
        for (var _j = 0; _j < _attributesPartArrayLength; _j += 2)
        {
            var _attributeKey = _attributesPartArray[_j];
            var _attributeValue = scr_hoversGetAttributeValue(_attributeKey, _attributesPartArray[_j + 1]);
            var _attributeName = scr_hoversGetAttributeName(_attributeKey);
            var _attributeValueString = scr_hoversGetAttributeString(_attributeKey, _attributeValue);
            var _attributeColor = scr_hoversGetAttributeColor(_attributeKey, _attributeValue, make_colour_rgb(114, 222, 142), make_colour_rgb(158, 27, 49), 16777215);
            scr_drawText(arg0, arg1 + _offsetY, _attributeName, 16777215, 0, 0, global.f_dmg, arg7);
            
            if (arg6 > 0 && ds_list_find_index(global.attribute_duration, _attributeKey) != -1)
                scr_draw_text_doublecolor(arg0 + arg2, arg1 + _offsetY, _attributeValueString, _attributesDurationString, _attributeColor, 16777215, 2, 0, arg7);
            else
                scr_drawText(arg0 + arg2, arg1 + _offsetY, _attributeValueString, _attributeColor, 2, 0, global.f_dmg, arg7);
            
            _offsetY += arg3;
        }
        
        _offsetY += arg4;
    }
}
