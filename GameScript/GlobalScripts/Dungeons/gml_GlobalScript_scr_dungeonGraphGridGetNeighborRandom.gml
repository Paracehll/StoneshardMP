function scr_dungeonGraphGridGetNeighborRandom(arg0, arg1, arg2 = true)
{
    var _rnd = arg2 ? [1, 2, 3] : [0, 1, 2, 3];
    var _size = array_length(_rnd);
    array_shuffle(_rnd);
    
    for (var i = 0; i < _size; i++)
    {
        var _dir = scr_dungeonGetDirection(_rnd[i]);
        var _x = activeGridX + _dir[0];
        var _y = activeGridY + _dir[1];
        
        if (!ds_grid_get(graphGrid, _x, _y).Collision)
            return _dir;
    }
    
    return -4;
}
