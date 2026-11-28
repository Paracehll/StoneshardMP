function scr_dungeonTileFindByType(arg0, arg1)
{
    var _tilesArray = arg0.TilesArray;
    var _size = array_length(_tilesArray);
    var _typeTyleArray = array_create(0);
    
    for (var i = 0; i < _size; i++)
    {
        var _tile = _tilesArray[i];
        
        with (_tile)
        {
            if (Type == arg1)
                array_push(_typeTyleArray, [X, Y]);
        }
    }
    
    return _typeTyleArray;
}
