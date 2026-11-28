function scr_fireFliesSpawner()
{
    var _roomCellsX = room_width div 26;
    var _roomCellsY = room_height div 26;
    var _regionBorder = 5;
    var _regionSize = 20 + (_regionBorder * 2);
    var _regionsX = _roomCellsX div _regionSize;
    var _regionsY = _roomCellsY div _regionSize;
    var _blockerMinDistance = 130;
    
    for (var _i = 0; _i < _regionsX; _i++)
    {
        for (var _j = 0; _j < _regionsY; _j++)
        {
            if (scr_chance_value(25))
            {
                repeat (10)
                {
                    var _x = irandom_range((_regionSize * _i) + _regionBorder, (_regionSize * (_i + 1)) - _regionBorder) * 26;
                    var _y = irandom_range((_regionSize * _j) + _regionBorder, (_regionSize * (_j + 1)) - _regionBorder) * 26;
                    var _freeCell = !scr_or_patern(_x, _y);
                    
                    if (_freeCell)
                    {
                        var _nearestBlocker = instance_nearest(_x, _y, c_questplace);
                        
                        if (_nearestBlocker == -4 || point_distance(_x, _y, _nearestBlocker.x, _nearestBlocker.y) >= _blockerMinDistance)
                        {
                            instance_create_depth(_x, _y, 0, o_firefly);
                            break;
                        }
                    }
                }
            }
        }
    }
}
