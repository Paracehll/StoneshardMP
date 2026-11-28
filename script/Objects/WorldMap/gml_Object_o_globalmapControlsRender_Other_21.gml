event_inherited();
var _spaceWidth = spaceWidth * surfaceScale;
var _offsetX = 0;
var _offsetY = 0;
scr_globalmapDrawBoard(0, 0, width, height, surfaceScale);

for (var _i = 0; _i < textMapsListSize; _i++)
{
    var _textMap = ds_list_find_value(textMapsList, _i);
    scr_colorTextDraw(_textMap, contentX + _offsetX, contentY + _offsetY);
    _offsetX += (ds_map_find_value(_textMap, "width") + _spaceWidth);
}
