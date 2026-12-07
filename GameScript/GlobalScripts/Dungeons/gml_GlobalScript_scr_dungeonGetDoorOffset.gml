function scr_dungeonGetDoorOffset(arg0, arg1, arg2, arg3)
{
    var _settings = o_dungeon_controller.settings;
    var _dungeonType = _settings.DungeonType;
    var _currentFloor = _settings.CurrentFloor;
    var _doorOffsetX = 0;
    var _doorOffsetY = 0;
    var _isHorizontal = arg1 == "west" || arg1 == "east";
    var _isVertical = arg1 == "south" || arg1 == "north";
    
    switch (arg0)
    {
        case "mid_and_mid":
            if (_isHorizontal)
                _doorOffsetX = (arg1 == "west") ? -16 : 8;
            
            break;
        
        case "mid_and_small":
        case "small_and_small":
            if (_isHorizontal)
                _doorOffsetY = 0;
            
            if (_isVertical)
            {
                switch (_dungeonType)
                {
                    case "Catacombs":
                        if (_currentFloor > 1)
                            _doorOffsetY = 20;
                        else
                            _doorOffsetY = (arg1 == "north") ? 10 : -8;
                        
                        break;
                    
                    case "Church":
                        if (_currentFloor == 1)
                            _doorOffsetY = 20;
                        else
                            _doorOffsetY = (arg1 == "north") ? 10 : -8;
                        
                        break;
                }
            }
            
            break;
        
        case "big_and_small":
            if (_isHorizontal)
                _doorOffsetY = 6;
            
            if (_isVertical)
            {
                _doorOffsetX = 13;
                _doorOffsetY = 16;
            }
    }
    
    return new Vector2(_doorOffsetX, _doorOffsetY);
}
