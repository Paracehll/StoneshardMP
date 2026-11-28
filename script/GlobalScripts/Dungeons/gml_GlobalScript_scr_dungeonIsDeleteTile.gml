function scr_dungeonIsDeleteTile(arg0, arg1, arg2)
{
    var _tilesArray = arg0.TilesArray;
    var _size = array_length(_tilesArray);
    
    for (var i = 0; i < _size; i++)
    {
        var _tile = _tilesArray[i];
        
        if (_tile.X == arg1 && _tile.Y == arg2 && _tile.Type == "DestroyerTag")
            return true;
    }
    
    return false;
}
