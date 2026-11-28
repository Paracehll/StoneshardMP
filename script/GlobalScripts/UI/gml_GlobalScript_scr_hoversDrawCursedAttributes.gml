function scr_hoversDrawCursedAttributes(arg0, arg1, arg2, arg3, arg4, arg5 = 0.5)
{
    var _attributesArrayLength = array_length(arg4);
    var _space = scr_actionsLogGetSpace();
    var _offsetY = 0;
    
    for (var _i = 0; _i < _attributesArrayLength; _i += 2)
    {
        var _attributeKey = arg4[_i];
        var _attributeValue = scr_hoversGetAttributeValue(_attributeKey, arg4[_i + 1]);
        var _attributeName = scr_hoversGetAttributeName(_attributeKey);
        var _attributeValueString = scr_hoversGetAttributeString(_attributeKey, _attributeValue);
        scr_drawText(arg0, arg1 + _offsetY, _attributeName, make_color_rgb(130, 72, 88), 0, 0, global.f_dmg, arg5);
        scr_drawText(arg0 + arg2, arg1 + _offsetY, _attributeValueString, make_color_rgb(130, 72, 88), 2, 0, global.f_dmg, arg5);
        _offsetY += arg3;
    }
}
