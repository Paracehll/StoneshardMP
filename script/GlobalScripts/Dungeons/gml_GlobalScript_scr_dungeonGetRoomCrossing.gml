function scr_dungeonGetRoomCrossing(arg0, arg1)
{
    var _crossingArray = array_create(0);
    var _size = array_length(arg1.TilesArray);
    
    for (var k = 0; k < _size; k++)
    {
        var _tileGlobalX = arg1.TilesArray[k].X + arg1.X;
        var _tileGlobalY = arg1.TilesArray[k].Y + arg1.Y;
        _tileGlobalX = clamp(_tileGlobalX, 0, ds_grid_width(canvasGrid) - 1);
        _tileGlobalY = clamp(_tileGlobalY, 0, ds_grid_height(canvasGrid) - 1);
        var _cell = ds_grid_get(canvasGrid, _tileGlobalX, _tileGlobalY);
        
        if (!__is_undefined(_cell) && _cell != 0 && _cell.Type == "Collision")
            array_push(_crossingArray, new Vector2(_tileGlobalX - arg0.X, _tileGlobalY - arg0.Y));
    }
    
    return _crossingArray;
}
