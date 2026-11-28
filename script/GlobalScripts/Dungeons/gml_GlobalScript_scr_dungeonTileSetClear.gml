function scr_dungeonTileSetClear(arg0, arg1, arg2, arg3 = true)
{
    var _tilesArray = arg0.TilesArray;
    var _size = array_length(_tilesArray);
    
    for (var i = 0; i < _size; i++)
    {
        var _tile = _tilesArray[i];
        
        with (_tile)
        {
            if (X == arg1 && Y == arg2)
                Clear = arg3;
        }
    }
}
