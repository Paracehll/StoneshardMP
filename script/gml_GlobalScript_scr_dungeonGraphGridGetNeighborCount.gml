function scr_dungeonGraphGridGetNeighborCount(arg0, arg1)
{
    var _count = 0;
    
    for (var i = 0; i < UnknownEnum.Value_4; i++)
    {
        var _direction = scr_dungeonGetDirection(i);
        var _x = arg0 + _direction[0];
        var _y = arg1 + _direction[1];
        
        if (ds_grid_get(graphGrid, _x, _y).Collision)
            _count++;
    }
    
    return _count;
}

enum UnknownEnum
{
    Value_4 = 4
}
