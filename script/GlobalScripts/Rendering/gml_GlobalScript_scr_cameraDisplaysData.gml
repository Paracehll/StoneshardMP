function scr_cameraDisplaysData()
{
    var _rectsDataArray = window_get_visible_rects(0, 0, 0, 0);
    var _rectsDataArrayLength = array_length(_rectsDataArray);
    var _displaysDataArray = [];
    
    if (_rectsDataArrayLength)
    {
        for (var _i = 0; _i < _rectsDataArrayLength; _i += 8)
        {
            var _x = _rectsDataArray[_i + 4];
            var _y = _rectsDataArray[_i + 5];
            var _width = _rectsDataArray[_i + 6] - _x;
            var _height = _rectsDataArray[_i + 7] - _y;
            array_push(_displaysDataArray, [_i / 8, _x, _y, _width, _height]);
        }
    }
    else
    {
        array_push(_displaysDataArray, [0, 0, 0, display_get_width(), display_get_height()]);
    }
    
    return _displaysDataArray;
}
