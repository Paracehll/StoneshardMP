function scr_hoversDrawAttitudeAttributes(arg0, arg1, arg2, arg3, arg4 = 0.5)
{
    var _attributesList = mid_text;
    var _attributesPositiveList = positive;
    var _attributesNegativeList = negative;
    var _attributesListSize = ds_list_size(_attributesList);
    var _attributesPositiveListSize = ds_list_size(_attributesPositiveList);
    var _attributesNegativeListSize = ds_list_size(_attributesNegativeList);
    var _offsetY = 0;
    
    for (var _i = 0; _i < _attributesListSize; _i++)
    {
        scr_drawText(arg0, arg1 + _offsetY, ds_list_find_value(_attributesList, _i), 16777215, 0, 0, global.f_dmg, arg4);
        _offsetY += arg3;
    }
    
    _offsetY = 0;
    
    for (var _i = 0; _i < _attributesPositiveListSize; _i++)
    {
        scr_drawText(arg0 + arg2, arg1 + _offsetY, ds_list_find_value(_attributesPositiveList, _i), make_colour_rgb(114, 222, 142), 2, 0, global.f_dmg, arg4);
        _offsetY += arg3;
    }
    
    for (var _i = 0; _i < _attributesNegativeListSize; _i++)
    {
        scr_drawText(arg0 + arg2, arg1 + _offsetY, ds_list_find_value(_attributesNegativeList, _i), make_colour_rgb(158, 27, 49), 2, 0, global.f_dmg, arg4);
        _offsetY += arg3;
    }
}
