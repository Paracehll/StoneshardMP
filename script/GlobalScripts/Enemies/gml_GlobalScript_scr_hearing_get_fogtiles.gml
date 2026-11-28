function scr_hearing_get_fogtiles()
{
    var _cellX = argument[0];
    var _cellY = argument[1];
    var _range = 1;
    var _array = false;
    var _arrayHeight = 0;
    
    if (argument_count >= 3)
        _range = argument[2];
    
    with (o_fogrender)
    {
        var _cellsX = (room_width div 26) - 2;
        var _cellsY = (room_height div 26) - 2;
        var _startX = max(1, _cellX - _range);
        var _endX = min(_cellsX, _cellX + _range);
        var _startY = max(1, _cellY - _range);
        var _endY = min(_cellsY, _cellY + _range);
        
        for (var _i = _startX; _i <= _endX; _i++)
        {
            for (var _j = _startY; _j <= _endY; _j++)
            {
                if (!ds_grid_get(fogmap, _i, _j))
                {
                    _array[_arrayHeight][0] = _i;
                    _array[_arrayHeight][1] = _j;
                    _arrayHeight++;
                }
            }
        }
    }
    
    return _array;
}
