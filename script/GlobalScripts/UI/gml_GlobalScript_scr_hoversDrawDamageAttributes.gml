function scr_hoversDrawDamageAttributes(arg0, arg1, arg2, arg3, arg4, arg5 = 0.5)
{
    var _attributesArrayLength = array_length(arg4);
    var _openRoundBracket = scr_actionsLogGetSymbol("openRoundBracket");
    var _closeRoundBracket = scr_actionsLogGetSymbol("closeRoundBracket");
    var _space = scr_actionsLogGetSpace();
    var _offsetY = 0;
    
    for (var _i = 0; _i < _attributesArrayLength; _i += 2)
    {
        var _attributeKey = arg4[_i];
        var _attributeValue = scr_hoversGetAttributeValue(_attributeKey, arg4[_i + 1]);
        var _attributeText = scr_hoversGetDamageAttributeString(_attributeValue) + _space + scr_hoversGetAttributeName(_attributeKey);
        var _attributeColor = scr_hoversGetDamageAttributeColor(_attributeKey);
        var _crashValue = math_round(ds_map_find_value_ext(crash_value_map, _attributeKey, 0));
        
        if (_crashValue > 0)
        {
            var _crashText = _openRoundBracket + "-" + string(_crashValue) + _space + "֍" + _closeRoundBracket;
            scr_draw_text_doublecolor(arg0 + (arg2 / 2), arg1 + _offsetY, _attributeText + _space, _crashText, _attributeColor, make_colour_rgb(158, 27, 49), 1, 0, arg5);
        }
        else
        {
            scr_drawText(arg0 + (arg2 / 2), arg1 + _offsetY, _attributeText, _attributeColor, 1, 0, global.f_dmg, arg5);
        }
        
        _offsetY += arg3;
    }
}
