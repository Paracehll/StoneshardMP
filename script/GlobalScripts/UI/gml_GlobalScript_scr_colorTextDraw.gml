function scr_colorTextDraw(arg0, arg1, arg2, arg3 = 0, arg4 = 0, arg5 = 0, arg6 = 1)
{
    var _textArray = ds_map_find_value(arg0, "textArray");
    var _textArrayLength = array_length(_textArray);
    var _rowsDataArray = ds_map_find_value(arg0, "rowsDataArray");
    var _rowsDataArrayLength = array_length(_rowsDataArray);
    var _indexRowsDataArray = 0;
    var _width = ds_map_find_value(arg0, "width");
    var _height = ds_map_find_value(arg0, "height");
    var _font = ds_map_find_value(arg0, "font");
    var _scale = ds_map_find_value(arg0, "scale");
    var _offsetX = 0;
    var _offsetY = 0;
    var _previousTextY = -1;
    var _previousFont = draw_get_font();
    var _previousAlpha = draw_get_alpha();
    draw_set_font(_font);
    draw_set_alpha(arg6);
    
    for (var _i = 0; _i < _textArrayLength; _i++)
    {
        var _text = _textArray[_i][0];
        var _color = _textArray[_i][1];
        var _textX = _textArray[_i][2];
        var _textY = _textArray[_i][3];
        
        if (_textY != _previousTextY)
        {
            _offsetX = 0;
            _offsetY = 0;
            _previousTextY = _textY;
            
            if (_indexRowsDataArray != _rowsDataArrayLength)
            {
                var _rowDataArray = _rowsDataArray[_indexRowsDataArray];
                var _rowWidth = _rowDataArray[0];
                var _shadowText = _rowDataArray[1];
                
                if (arg3 == 2)
                    _offsetX = _width - _rowWidth;
                else if (arg3 == 1 || arg3 == 1)
                    _offsetX = (_width - _rowWidth) / 2;
                
                if (arg4 == 2)
                    _offsetX -= _width;
                else if (arg4 == 1 || arg4 == 1)
                    _offsetX -= (_width / 2);
                
                if (arg5 == 2)
                    _offsetY -= _height;
                else if (arg5 == 1 || arg5 == 1)
                    _offsetY -= (_height / 2);
                
                draw_set_color(c_black);
                draw_text_transformed(arg1 + _textX + _offsetX + (2 * _scale), arg2 + _textY + _offsetY + (2 * _scale), _shadowText, _scale, _scale, 0);
                _indexRowsDataArray++;
            }
        }
        
        draw_set_color(_color);
        draw_text_transformed(arg1 + _textX + _offsetX, arg2 + _textY + _offsetY, _text, _scale, _scale, 0);
    }
    
    draw_set_color(c_white);
    draw_set_alpha(_previousAlpha);
    draw_set_font(_previousFont);
}
