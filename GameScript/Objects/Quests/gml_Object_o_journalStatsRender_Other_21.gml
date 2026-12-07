var _offsetY = 0;
var _number = 0;
var _bgSpace = 2 * surfaceScale;

for (var _i = 0; _i < statsDataArrayLength; _i++)
{
    var _statsDataPartArray = statsDataArray[_i];
    var _statsDataPartArrayLength = array_length(_statsDataPartArray);
    
    for (var _j = 0; _j < _statsDataPartArrayLength; _j += 2)
    {
        var _name = _statsDataPartArray[_j];
        var _value = _statsDataPartArray[_j + 1];
        
        if (scr_isNumberEven(_number))
            scr_drawBG(_bgSpace, contentY + _offsetY, width - (_bgSpace * 2), fontDmgHeight, make_color_rgb(29, 30, 39), 1);
        
        scr_drawText(contentX, contentY + _offsetY, _name, 16777215, 0, 0, global.f_dmg, textScale, 1);
        scr_drawText(contentX + contentWidth, contentY + _offsetY, _value, 16777215, 2, 0, global.f_dmg, textScale, 1);
        _offsetY += fontDmgHeight;
        _number++;
    }
    
    _offsetY += spaceHeight;
}
