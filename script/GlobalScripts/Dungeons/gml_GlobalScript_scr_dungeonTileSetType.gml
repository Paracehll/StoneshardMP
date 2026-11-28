function scr_dungeonTileSetType(arg0, arg1, arg2, arg3 = "Null")
{
    var _tilesArray = arg0.TilesArray;
    var _size = array_length(_tilesArray);
    
    for (var i = 0; i < _size; i++)
    {
        var _tile = _tilesArray[i];
        
        with (_tile)
        {
            if (X == arg1 && Y == arg2)
            {
                Type = arg3;
                scr_dungeonSetCanvasGrid(arg1 + arg0.X, arg2 + arg0.Y, arg1, arg2, arg3);
                exit;
            }
        }
    }
    
    scr_dungeonSetCanvasGrid(arg1 + arg0.X, arg2 + arg0.Y, arg1, arg2, arg3);
}
