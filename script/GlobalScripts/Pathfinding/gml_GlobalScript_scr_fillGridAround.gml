function scr_fillGridAround()
{
    var _grid = argument[0];
    var _centerX = argument[1];
    var _centerY = argument[2];
    var _value = argument[3];
    var _offsetX = 1;
    var _offsetY = 1;
    
    if (argument_count >= 5)
        _offsetX = argument[4];
    
    if (argument_count >= 6)
        _offsetY = argument[5];
    
    var _startX = _centerX - _offsetX;
    var _endX = _centerX + _offsetX;
    var _startY = _centerY - _offsetY;
    var _endY = _centerY + _offsetY;
    
    for (var _i = _startX; _i <= _endX; _i++)
    {
        for (var _j = _startY; _j <= _endY; _j++)
            ds_grid_set(_grid, _i, _j, _value);
    }
}
