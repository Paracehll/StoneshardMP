function scr_dungeonFillGapInRoomConnect(arg0, arg1, arg2, arg3)
{
    var _HasWall = function(arg0, arg1, arg2 = 2)
    {
        var _xx = arg0 * 26;
        var _yy = arg1 * 26;
        var _target = collision_rectangle(_xx + arg2, _yy + arg2, (_xx + 26) - arg2, (_yy + 26) - arg2, o_caveWall, true, true);
        var _target2 = collision_rectangle(_xx + arg2, _yy + arg2, (_xx + 26) - arg2, (_yy + 26) - arg2, o_barrier_undestroyed, true, true);
        var _isCaveWall = _target != -4;
        var _isBarrier = _target2 != -4;
        return _isCaveWall || _isBarrier;
    };
    
    var _GetIndex = function(arg0 = "")
    {
        var _index = 0;
        var _class = settings.DungeonClass;
        
        if (_class == "MineAbandoned" || _class == "MineBandits")
            _index = choose(2, 3, 4);
        else
            _index = choose(0, 1);
        
        return _index;
    };
    
    var _isHorizontal = arg2.Type == "west" || arg2.Type == "east";
    var _isVertical = !_isHorizontal;
    
    if (_isHorizontal)
    {
        _startX = (arg2.Type == "bigCave") ? (arg0.X + arg2.X) : (arg1.X + arg3.X);
        _startY = (arg2.Size == "bigCave") ? (arg0.Y + arg2.Y) : (arg1.Y + arg3.Y);
        var _x1 = _startX;
        var _x2 = _startX;
        
        for (var i = -1; i > -5; i--)
        {
            if (_HasWall(_startX + i, _startY - 1, 9))
                break;
            
            _x1 = _startX + i;
        }
        
        for (var i = 1; i < 5; i++)
        {
            if (_HasWall(_startX + i, _startY - 1, 9))
                break;
            
            _x2 = _startX + i;
        }
        
        if ((_x1 == _startX && _x2 != _startX) && _HasWall(_startX, _startY - 1, 9))
            _x1 = _startX + 1;
        
        if ((_x1 != _startX && _x2 == _startX) && _HasWall(_startX, _startY - 1, 9))
            _x2 = _startX - 1;
        
        var _w = (_x2 - _x1) + 1;
        
        if (_w < 3)
        {
            for (var i = 0; i < _w; i++)
            {
                instance_create_depth(((_x1 + i) * 26) + 13, ((_startY - 1) * 26) + 9, 0, o_caveWall01);
                instance_create_depth((_x1 + i) * 26, ((_startY - 4) * 26) + 52, 0, o_caveWall20);
                instance_create_depth((_startX + i) * 26, (_startY - 1) * 26, 0, o_free_place);
            }
        }
        
        if (_w == 3)
        {
            for (var i = 0; i < _w; i++)
            {
                instance_create_depth((_x1 + i) * 26, ((_startY - 4) * 26) + 52, 0, o_caveWall20);
                instance_create_depth((_startX + i) * 26, (_startY - 1) * 26, 0, o_free_place);
            }
            
            var _wall = instance_create_depth(_x1 * 26, (_startY - 2) * 26, 0, o_cave_walldecor05);
            _wall.image_index = _GetIndex();
        }
        
        if (_w > 3)
        {
            for (var i = 0; i < _w; i++)
            {
                instance_create_depth((_x1 + i) * 26, ((_startY - 4) * 26) + 52, 0, o_caveWall20);
                instance_create_depth((_startX + i) * 26, (_startY - 1) * 26, 0, o_free_place);
                
                if (i > 2)
                    instance_create_depth(((_x1 + i) * 26) + 13, ((_startY - 1) * 26) + 9, 0, o_caveWall01);
            }
            
            var _wall = instance_create_depth(_x1 * 26, (_startY - 2) * 26, 0, o_cave_walldecor05);
            _wall.image_index = _GetIndex();
        }
        
        _x1 = _startX;
        _x2 = _startX;
        
        for (var i = -1; i > -5; i--)
        {
            if (_HasWall(_startX + i, _startY + 2, 9))
                break;
            
            _x1 = _startX + i;
        }
        
        for (var i = 1; i < 5; i++)
        {
            if (_HasWall(_startX + i, _startY + 2, 9))
                break;
            
            _x2 = _startX + i;
        }
        
        _w = (_x2 - _x1) + 1;
        
        for (var i = 0; i < _w; i++)
        {
            instance_create_depth((_x1 + i) * 26, ((_startY + 2) * 26) + 26, 0, o_caveWall08);
            instance_create_depth((_x1 + i) * 26, ((_startY + 2) * 26) + 52, 0, o_caveWall20);
        }
    }
    
    if (_isVertical)
    {
        _startX = (arg2.Type != "bigCave") ? (arg0.X + arg2.X) : (arg1.X + arg3.X);
        _startY = (arg2.Type != "bigCave") ? (arg0.Y + arg2.Y) : (arg1.Y + arg3.Y);
        var _y1 = _startY;
        var _y2 = _startY;
        
        for (var i = -1; i > -5; i--)
        {
            if (_HasWall(_startX - 1, _startY + i, 9))
                break;
            
            _y1 = _startY + i;
        }
        
        for (var i = 1; i < 5; i++)
        {
            if (_HasWall(_startX - 1, _startY + i, 9))
                break;
            
            _y2 = _startY + i;
        }
        
        var _w = (_y2 - _y1) + 1;
        
        for (var i = 0; i < _w; i++)
        {
            instance_create_depth((_startX - 1) * 26, (_y1 + i + 1) * 26, 0, o_caveWall05);
            instance_create_depth((_startX - 2) * 26, (_y1 + i + 1) * 26, 0, o_caveWall20);
        }
        
        _y1 = _startY;
        _y2 = _startY;
        
        for (var i = -1; i > -5; i--)
        {
            if (_HasWall(_startX + 3, _startY + i, 9))
                break;
            
            _y1 = _startY + i;
        }
        
        for (var i = 1; i < 5; i++)
        {
            if (_HasWall(_startX + 3, _startY + i, 9))
                break;
            
            _y2 = _startY + i;
        }
        
        _w = (_y2 - _y1) + 1;
        
        for (var i = 0; i < _w; i++)
        {
            instance_create_depth((_startX + 4) * 26, (_y1 + i + 1) * 26, 0, o_caveWall04);
            instance_create_depth((_startX + 3) * 26, (_y1 + i + 1) * 26, 0, o_caveWall20);
        }
    }
    
    var _startX = _isHorizontal ? -2 : -1;
    var _startY = _isHorizontal ? 0 : -2;
    var _endX = _isHorizontal ? 3 : 4;
    var _endY = _isHorizontal ? 3 : 3;
    var _targetX = (arg2.Type == "bigCave") ? (arg0.X + arg2.X) : (arg1.X + arg3.X);
    var _targetY = (arg2.Size == "bigCave") ? (arg0.Y + arg2.Y) : (arg1.Y + arg3.Y);
    
    for (var _x = _startX; _x < _endX; _x++)
    {
        for (var _y = _startY; _y < _endY; _y++)
        {
            var _cell = ds_grid_get(canvasGrid, _targetX + _x, _targetY + _y);
            
            if (_cell == 0)
                continue;
            
            var _type = _cell.Type;
            
            if (_type == "Free")
            {
                if (scr_chance_value(25))
                {
                    with (instance_create_depth(((_targetX + _x) * 26) + irandom_range(0, 26), ((_targetY + _y) * 26) + irandom_range(0, 26), 0, o_caveStones))
                        image_index = irandom(5);
                }
            }
        }
    }
}
