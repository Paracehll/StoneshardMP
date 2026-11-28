function scr_hoversDrawWeaponEnchantedAttributes(arg0, arg1, arg2, arg3, arg4, arg5 = 0.5)
{
    var _attributesArrayHeight = array_length(arg4);
    var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
    var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
    var _space = scr_actionsLogGetSpace();
    var _offsetY = 0;
    
    for (var _i = 0; _i < _attributesArrayHeight; _i += 2)
    {
        var _attributeKey = arg4[_i];
        var _attributeValue = scr_hoversGetAttributeValue(_attributeKey, arg4[_i + 1]);
        var _attributeName = scr_hoversGetAttributeName(_attributeKey);
        var _attributeValueString = scr_hoversGetAttributeValueString(_attributeKey, _attributeValue);
        var _crashValue = math_round(ds_map_find_value_ext(crash_value_map, _attributeKey, 0));
        scr_drawText(arg0, arg1 + _offsetY, _attributeName, make_colour_rgb(39, 177, 234), 0, 0, global.f_dmg, arg5);
        
        if (_crashValue > 0)
        {
            var _crashText = _openRoundBracket + "-" + string(_crashValue) + _space + "֍" + _closeRoundBracket;
            scr_draw_text_doublecolor(arg0 + arg2, arg1 + _offsetY, _attributeValueString + _space, _crashText, make_colour_rgb(39, 177, 234), make_colour_rgb(158, 27, 49), 2, 0, arg5);
        }
        else
        {
            scr_drawText(arg0 + arg2, arg1 + _offsetY, _attributeValueString, make_colour_rgb(39, 177, 234), 2, 0, global.f_dmg, arg5);
        }
        
        _offsetY += arg3;
    }
}
