function scr_dungeonBlackWallsDestroy(arg0, arg1, arg2, arg3)
{
    var _tilesArray = arg0.TilesArray;
    var _size = array_length(_tilesArray);
    var _wall = scr_dungeonGetWallsPreset("wall");
    
    for (var i = 0; i < _size; i++)
    {
        var _tile = _tilesArray[i];
        
        if (_tile.X == arg1 && _tile.Y == arg2)
        {
            var _objectsArraySize = array_length(_tile.ObjectsArray);
            var _objects = array_create(0);
            
            for (var k = 0; k < _objectsArraySize; k++)
            {
                var _object = _tile.ObjectsArray[k];
                
                if (!(_object.Name == _wall && _object.ImageIndex == 0))
                    array_push(_objects, _object);
            }
            
            if (!arg3)
                ds_grid_set(blackWall, arg0.X + _tile.X, arg0.Y + _tile.Y, 1);
            
            _tile.Clear = false;
            _tile.ObjectsArray = _objects;
        }
    }
}
