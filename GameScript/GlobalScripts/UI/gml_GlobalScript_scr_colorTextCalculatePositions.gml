function scr_colorTextCalculatePositions(arg0, arg1, arg2, arg3, arg4)
{
    var _partsArrayLength = array_length(arg1);
    var _width = 0;
    var _height = scr_stringGetHeight(" ", arg4, arg3);
    var _array = [];
    var _rowsDataArray = [];
    var _indexArray = 0;
    var _indexRowsDataArray = 0;
    var _previousFont = draw_get_font();
    var _rows = 1;
    var _offsetX = 0;
    var _offsetY = 0;
    var _shadowText = "";
    var _shadowTextHas = false;
    draw_set_font(arg4);
    
    for (var _i = 0; _i < _partsArrayLength; _i++)
    {
        var _text = arg1[_i][0];
        var _color = arg1[_i][1];
        
        if (_text == "\n")
        {
            if (_offsetX > _width)
                _width = _offsetX;
            
            if (_shadowTextHas)
            {
                _rowsDataArray[_indexRowsDataArray][0] = _offsetX;
                _rowsDataArray[_indexRowsDataArray][1] = _shadowText;
                _indexRowsDataArray++;
                _shadowText = "";
                _shadowTextHas = false;
            }
            
            _rows++;
            _offsetX = 0;
            _offsetY += _height;
        }
        else
        {
            var _textWidth = string_width(_text) * arg3;
            _array[_indexArray][0] = _text;
            _array[_indexArray][1] = _color;
            _array[_indexArray][2] = _offsetX;
            _array[_indexArray][3] = _offsetY;
            _indexArray++;
            _offsetX += _textWidth;
            _shadowText += _text;
            _shadowTextHas = true;
        }
        
        if ((_i + 1) == _partsArrayLength)
        {
            if (_offsetX > _width)
                _width = _offsetX;
            
            if (_shadowTextHas)
            {
                _rowsDataArray[_indexRowsDataArray][0] = _offsetX;
                _rowsDataArray[_indexRowsDataArray][1] = _shadowText;
            }
        }
    }
    
    draw_set_font(_previousFont);
    ds_map_add(arg0, "textArray", _array);
    ds_map_add(arg0, "rowsDataArray", _rowsDataArray);
    ds_map_add(arg0, "width", _width);
    ds_map_add(arg0, "height", _rows * _height);
    ds_map_add(arg0, "rowHeight", _height);
    ds_map_add(arg0, "rows", _rows);
    ds_map_add(arg0, "font", arg4);
    ds_map_add(arg0, "scale", arg3);
}
