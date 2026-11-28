function scr_dungeonObjectInTileDestroy(arg0, arg1, arg2, arg3, arg4 = true)
{
    var _tilesArray = arg0.TilesArray;
    var _tilesArraySize = array_length(_tilesArray);
    
    for (var i = 0; i < _tilesArraySize; i++)
    {
        var _tile = _tilesArray[i];
        
        if (_tile.X == arg1 && _tile.Y == arg2)
        {
            var _objectsArraySize = array_length(_tile.ObjectsArray);
            var k = _objectsArraySize - 1;
            
            while (k >= 0)
            {
                if (_tile.ObjectsArray[k].Name == arg3)
                    array_delete(_tile.ObjectsArray, k, 1);
                
                k--;
            }
            
            if (arg4)
            {
                _tile.Clear = false;
                _tile.Type = "ClearTile";
            }
            
            exit;
        }
    }
}
