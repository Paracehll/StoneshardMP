function scr_dungeonObjectInTileReplaceObject(arg0, arg1, arg2, arg3, arg4)
{
    var _tilesArray = arg0.TilesArray;
    var _tilesArraySize = array_length(_tilesArray);
    
    for (var i = 0; i < _tilesArraySize; i++)
    {
        var _tile = _tilesArray[i];
        
        if (_tile.X == arg1 && _tile.Y == arg2)
        {
            var _objectsArraySize = array_length(_tile.ObjectsArray);
            
            for (var k = 0; k < _objectsArraySize; k++)
            {
                var _id = __asset_get_index(_tile.ObjectsArray[k].Name);
                
                if (object_is_ancestor(_id, arg3) || _id == arg3)
                {
                    _tile.ObjectsArray[k] = arg4;
                    break;
                }
            }
        }
    }
}
