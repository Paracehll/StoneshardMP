function scr_dungeonObjectInTileAllDestroy(arg0, arg1, arg2, arg3 = [], arg4 = true, arg5 = false)
{
    var _tilesArray = arg0.TilesArray;
    var _tilesArraySize = array_length(_tilesArray);
    var _hasWall = false;
    
    for (var i = 0; i < _tilesArraySize; i++)
    {
        var _tile = _tilesArray[i];
        
        if (_tile.X == arg1 && _tile.Y == arg2)
        {
            var _objectsArraySize = array_length(_tile.ObjectsArray);
            var _objects = array_create(0);
            
            if (array_length(arg3) > 0)
            {
                for (var k = 0; k < _objectsArraySize; k++)
                {
                    for (var j = 0; j < array_length(arg3); j++)
                    {
                        var _obj = arg3[j];
                        var _id = __asset_get_index(_tile.ObjectsArray[k].Name);
                        
                        if (object_is_ancestor(_id, _obj) || _id == _obj)
                        {
                            if (object_is_ancestor(_id, c_wall_bottom))
                                _hasWall = true;
                            
                            array_push(_objects, _tile.ObjectsArray[k]);
                            break;
                        }
                    }
                }
                
                _tile.ObjectsArray = _objects;
            }
            else
            {
                _tile.ObjectsArray = [];
            }
            
            if (arg4)
            {
                _tile.Clear = false;
                _tile.Type = "ClearTile";
            }
            
            if (arg5)
                _tile.Type = _hasWall ? "Collision" : "Free";
            
            exit;
        }
    }
}
