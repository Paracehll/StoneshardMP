function scr_hoversDrawTradeAttributes(arg0, arg1, arg2, arg3, arg4, arg5 = 0.5)
{
    var _attributesListSize = ds_list_size(arg4);
    var _colorTextMap = __dsDebuggerMapCreate();
    var _offsetY = 0;
    
    for (var _i = 0; _i < _attributesListSize; _i++)
    {
        var _attributeDataArray = ds_list_find_value(arg4, _i);
        var _name = _attributeDataArray[1];
        var _value = _attributeDataArray[2];
        var _color = _attributeDataArray[3];
        scr_colorTextCreate(_colorTextMap, _value, _color, arg2, arg5);
        scr_drawText(arg0, arg1 + _offsetY, _name, make_colour_rgb(157, 154, 154), 0, 0, global.f_dmg, arg5, 1);
        scr_colorTextDraw(_colorTextMap, arg0 + arg2, arg1 + _offsetY, 0, 2);
        _offsetY += arg3;
    }
    
    _colorTextMap = __dsDebuggerMapDestroy(_colorTextMap);
}
