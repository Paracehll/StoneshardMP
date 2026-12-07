function scr_dungeonGetNewRoomCoordinate(arg0, arg1, arg2, arg3, arg4 = false)
{
    var _x = 0;
    var _y = 0;
    var _offsetX = 0;
    var _offsetY = 0;
    var _isVertical = arg2.Type == "south" || arg2.Type == "north";
    var _isHorizontal = arg2.Type == "east" || arg2.Type == "west";
    
    if (!arg2.Modified && (((arg2.Size == "big" && arg3.Size == "small") || (arg2.Size == "small" && arg3.Size == "big")) || ((arg2.Size == "mid" && arg3.Size == "small") || (arg2.Size == "small" && arg3.Size == "mid"))))
    {
        if (_isVertical)
        {
            if (arg1.Type != "bastion_StolenGoods")
                arg2.X += 1;
        }
        
        if (_isHorizontal)
            arg2.Y += 1;
        
        arg2.Modified = true;
    }
    
    var _isCave = settings.DungeonType == "Cave";
    
    switch (arg2.Type)
    {
        case "south":
            _offsetX = 0;
            _offsetY = 0;
            break;
        
        case "north":
            _offsetX = 0;
            _offsetY = 0;
            break;
        
        case "east":
            _offsetX = 1;
            _offsetY = 0;
            break;
        
        case "west":
            _offsetX = -1;
            _offsetY = 0;
            break;
    }
    
    if (arg4)
    {
        switch (arg2.Type)
        {
            case "south":
                _offsetY = -1;
                break;
            
            case "north":
                _offsetY = 1;
                break;
            
            case "east":
                _offsetX = 0;
                break;
            
            case "west":
                _offsetX = 0;
                break;
        }
    }
    
    if (_isCave)
    {
        switch (arg2.Type)
        {
            case "south":
                _offsetX = 0;
                _offsetY = -1;
                break;
            
            case "north":
                _offsetX = 0;
                _offsetY = 1;
                break;
            
            case "east":
                _offsetX = 0;
                _offsetY = 0;
                break;
            
            case "west":
                _offsetX = 0;
                _offsetY = 0;
                break;
        }
        
        if (arg4)
        {
            switch (arg2.Type)
            {
                case "south":
                    _offsetX = 1;
                    _offsetY = 0;
                    break;
                
                case "north":
                    _offsetX = 1;
                    _offsetY = 0;
                    break;
                
                case "east":
                    _offsetX = 0;
                    _offsetY = 1;
                    break;
                
                case "west":
                    _offsetX = 0;
                    _offsetY = 1;
                    break;
            }
        }
    }
    
    _x = ((arg0.X + arg2.X) - arg3.X) + _offsetX;
    _y = ((arg0.Y + arg2.Y) - arg3.Y) + _offsetY;
    
    if (arg0.Type == "crypt_SoulWells")
    {
        if (arg2.Type == "north")
        {
            _y -= 1;
            arg3.HasCorridor = true;
        }
    }
    
    arg1.X = _x;
    arg1.Y = _y;
}
