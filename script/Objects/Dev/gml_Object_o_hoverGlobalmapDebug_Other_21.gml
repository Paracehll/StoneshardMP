event_inherited();
var _offsetY = 0;
var _rowsCount = contentHeight div fontDmgHeight;

for (var _i = 0; _i < _rowsCount; _i++)
{
    if (scr_isNumberEven(_i))
        scr_drawBG(0, contentY + _offsetY, width, fontDmgHeight, make_color_rgb(29, 30, 39), 1);
    
    _offsetY += fontDmgHeight;
}

_offsetY = 0;

for (var _i = 0; _i < dataTextArrayLength; _i++)
{
    var _textPartArray = dataTextArray[_i];
    var _textPartArrayLength = array_length(_textPartArray);
    
    for (var _j = 0; _j < _textPartArrayLength; _j += 2)
    {
        var _textLeft = _textPartArray[_j];
        var _textRight = _textPartArray[_j + 1];
        
        if (_textLeft != "" && _textRight != "")
        {
            scr_drawText(contentX, contentY + _offsetY, _textLeft, 16777215, 0, 0, global.f_dmg, textScale, 1);
            scr_drawText(contentX + contentWidth, contentY + _offsetY, _textRight, 16777215, 2, 0, global.f_dmg, textScale, 1);
            _offsetY += fontDmgHeight;
        }
        else
        {
            scr_drawTextExt(contentX, contentY + _offsetY, _textLeft, make_colour_rgb(157, 154, 154), contentWidth, 0, 0, global.f_dmg, textScale);
            _offsetY += scr_stringGetHeight(_textLeft, global.f_dmg, textScale);
        }
    }
    
    _offsetY += fontDmgHeight;
}
