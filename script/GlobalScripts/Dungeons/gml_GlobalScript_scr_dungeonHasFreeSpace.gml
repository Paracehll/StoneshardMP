function scr_dungeonHasFreeSpace(arg0, arg1, arg2, arg3)
{
    if (arg2 == -4 || arg3 == -4)
        return false;
    
    var _isSecretRoom = arg2.IsSecret || arg3.IsSecret;
    scr_dungeonGetNewRoomCoordinate(arg0, arg1, arg2, arg3, _isSecretRoom);
    var _tilesArray = arg1.TilesArray;
    var _arraySize = array_length(_tilesArray);
    var _canvasGrid = canvasGrid;
    var _exeptArray = array_create(0);
    
    var _addExeptTiles = function(arg0, arg1, arg2, arg3, arg4)
    {
        for (var _x = arg2[0]; _x <= arg2[1]; _x++)
        {
            for (var _y = arg3[0]; _y <= arg3[1]; _y++)
                array_push(arg4, [arg0 + _x, arg1 + _y]);
        }
    };
    
    if (settings.DungeonType == "Cave")
    {
        if (arg2.Type == "west" || arg2.Type == "east")
        {
            var _firsCoordX = arg1.X + arg3.X;
            var _firsCoordY = arg1.Y + arg3.Y;
            _addExeptTiles(_firsCoordX, _firsCoordY, [-5, 5], [-5, 5], _exeptArray);
        }
        
        if (arg2.Type == "south" || arg2.Type == "north")
        {
            var _firsCoordX = arg0.X;
            var _firsCoordY = arg0.Y + arg0.Height;
            _addExeptTiles(_firsCoordX, _firsCoordY, [0, arg0.Width], [-1, 0], _exeptArray);
            _firsCoordX = arg1.X + arg3.X;
            _firsCoordY = arg1.Y + arg3.Y;
            _addExeptTiles(_firsCoordX, _firsCoordY, [-5, 5], [-5, 5], _exeptArray);
        }
    }
    else
    {
        if (arg2.Type == "south")
        {
            var _firsCoordX = arg0.X;
            var _firsCoordY = arg0.Y + arg0.Height;
            _addExeptTiles(_firsCoordX, _firsCoordY, [0, arg0.Width], [-1, 0], _exeptArray);
        }
        
        if (arg2.Type == "north")
        {
            var _firsCoordX = arg0.X;
            var _firsCoordY = arg0.Y;
            _addExeptTiles(_firsCoordX, _firsCoordY, [0, arg0.Width], [-1, 1], _exeptArray);
        }
    }
    
    var _minMax = scr_dungeonGetMinMax();
    var _width = (_minMax[2] - _minMax[0]) + arg1.Width;
    var _height = (_minMax[3] - _minMax[1]) + arg1.Height;
    var _maxWidth = ds_grid_width(_canvasGrid) - 1;
    var _maxHeight = ds_grid_height(_canvasGrid) - 1;
    
    if (_height >= 280 || _width >= 490)
        return false;
    
    for (var i = 0; i < _arraySize; i++)
    {
        with (_tilesArray[i])
        {
            if (Type == "Null")
                continue;
            
            var isExept = function(arg0, arg1, arg2)
            {
                var _size = array_length(arg2);
                
                for (var i = 0; i < _size; i++)
                {
                    var _entry = arg2[i];
                    
                    if (_entry[0] == arg0 && _entry[1] == arg1)
                        return true;
                }
                
                return false;
            };
            
            var _tileGlobalX = clamp(X + arg1.X, 0, _maxWidth);
            var _tileGlobalY = clamp(Y + arg1.Y, 0, _maxHeight);
            var _cell = ds_grid_get(_canvasGrid, _tileGlobalX, _tileGlobalY);
            
            if (!__is_undefined(_cell) && _cell != 0 && (_cell.Type != "Free" && _cell.Type != "Null"))
            {
                if (!isExept(_tileGlobalX, _tileGlobalY, _exeptArray))
                    return false;
            }
        }
    }
    
    return true;
}
