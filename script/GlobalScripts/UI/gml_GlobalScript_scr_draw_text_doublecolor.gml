function scr_draw_text_doublecolor()
{
    var _x = argument[0];
    var _y = argument[1];
    var _textFirst = string(argument[2]);
    var _textSecond = string(argument[3]);
    var _colorFirst = argument[4];
    var _colorSecond = argument[5];
    var _originX = 0;
    var _originY = 0;
    var _scale = 0.5;
    var _font = global.f_dmg;
    var _previousFont = draw_get_font();
    var _returnSize = false;
    
    if (argument_count >= 7)
        _originX = argument[6];
    
    if (argument_count >= 8)
        _originY = argument[7];
    
    if (argument_count >= 9)
        _scale = argument[8];
    
    if (argument_count >= 10)
        _font = argument[9];
    
    if (argument_count >= 11)
        _returnSize = argument[10];
    
    var _colorThird;
    
    if (argument_count >= 12)
        _colorThird = argument[11];
    
    var _textThird;
    
    if (argument_count >= 13)
        _textThird = string(argument[12]);
    
    draw_set_font(_font);
    var _textFull = _textFirst + _textSecond;
    var _textFirstWidth = string_width(_textFirst) * _scale;
    var _textSecondWidth = string_width(_textSecond) * _scale;
    var _textWidth = _textFirstWidth + _textSecondWidth;
    
    if (argument_count >= 13)
    {
        _textFull = _textFull + _textThird;
        var _textThirdWidth = string_width(_textThird) * _scale;
        _textWidth = _textWidth + _textThirdWidth;
    }
    
    var _textHeight = string_height(_textFull) * _scale;
    var _offsetX = 0;
    var _offsetY = 0;
    
    if (_originX == 2)
        _offsetX -= _textWidth;
    else if (_originX == 1 || _originX == 1)
        _offsetX -= (_textWidth / 2);
    
    if (_originY == 2)
        _offsetY -= _textHeight;
    else if (_originY == 1 || _originY == 1)
        _offsetY -= (_textHeight / 2);
    
    draw_set_color(c_black);
    draw_text_transformed(_x + _offsetX + (2 * _scale), _y + _offsetY + (2 * _scale), _textFull, _scale, _scale, 0);
    draw_set_color(_colorFirst);
    draw_text_transformed(_x + _offsetX, _y + _offsetY, _textFirst, _scale, _scale, 0);
    draw_set_color(_colorSecond);
    draw_text_transformed(_x + _offsetX + _textFirstWidth, _y + _offsetY, _textSecond, _scale, _scale, 0);
    
    if (argument_count >= 13)
    {
        draw_set_color(_colorThird);
        draw_text_transformed(_x + _offsetX + (_textFirstWidth + _textSecondWidth), _y + _offsetY, _textThird, _scale, _scale, 0);
    }
    
    draw_set_color(c_white);
    draw_set_font(_previousFont);
    
    if (_returnSize)
        return [_textWidth, _textHeight];
}
