function scr_hoversDrawConsumEnchantedAttributes(arg0, arg1, arg2, arg3, arg4, arg5, arg6 = 0.5)
{
    var _attributesArrayHeight = array_length(arg4);
    var _attributesDurationString = "N/A";
    var _offsetY = 0;
    
    if (arg5 > 0)
    {
        var _space = scr_actionsLogGetSpace();
        var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
        var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
        _attributesDurationString = _space + _openRoundBracket + string(arg5) + _space + ds_list_find_value(global.other_hover, 57) + _closeRoundBracket;
    }
    
    for (var _i = 0; _i < _attributesArrayHeight; _i += 2)
    {
        var _attributeKey = arg4[_i];
        var _attributeValue = scr_hoversGetAttributeValue(_attributeKey, arg4[_i + 1]);
        var _attributeName = scr_hoversGetAttributeName(_attributeKey);
        var _attributeValueString = scr_hoversGetAttributeString(_attributeKey, _attributeValue);
        scr_drawText(arg0, arg1 + _offsetY, _attributeName, make_colour_rgb(39, 177, 234), 0, 0, global.f_dmg, arg6);
        
        if (arg5 > 0 && ds_list_find_index(global.attribute_duration, _attributeKey) != -1)
            scr_draw_text_doublecolor(arg0 + arg2, arg1 + _offsetY, _attributeValueString, _attributesDurationString, make_colour_rgb(39, 177, 234), 16777215, 2, 0, arg6);
        else
            scr_drawText(arg0 + arg2, arg1 + _offsetY, _attributeValueString, make_colour_rgb(39, 177, 234), 2, 0, global.f_dmg, arg6);
        
        _offsetY += arg3;
    }
}
