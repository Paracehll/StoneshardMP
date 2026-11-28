function scr_dungeonCleanUpPassage(arg0, arg1, arg2, arg3, arg4 = false)
{
    var _whiteList = o_dungeon_controller.whiteListConnects;
    var _isHorizontal = arg2 == "west" || arg2 == "east";
    var _isVertical = arg2 == "north" || arg2 == "south";
    
    if (_isHorizontal)
    {
        switch (arg3)
        {
            case "secret":
                var _isCave = settings.DungeonType == "Cave";
                
                if (!_isCave)
                {
                    for (var _y = -2; _y < 1; _y++)
                    {
                        scr_dungeonObjectInTileAllDestroy(arg0, arg1.X, arg1.Y + _y, _whiteList);
                        scr_dungeonTileSetClear(arg0, arg1.X, arg1.Y + _y, false);
                    }
                }
                else
                {
                    if (arg2 == "west")
                    {
                        for (var _x = 0; _x < 3; _x++)
                        {
                            for (var _y = -2; _y < 5; _y++)
                            {
                                array_push(_whiteList, 9455);
                                scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList, false);
                            }
                        }
                        
                        for (var _x = 0; _x < 3; _x++)
                        {
                            for (var _y = -1; _y < 3; _y++)
                            {
                                if (_y != -1)
                                    scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Free");
                                
                                scr_dungeonObjectInTileDestroy(arg0, arg1.X + _x, arg1.Y + _y, "o_light_wall", false);
                            }
                        }
                    }
                    
                    if (arg2 == "east")
                    {
                        for (var _x = -3; _x < 2; _x++)
                        {
                            for (var _y = -2; _y < 5; _y++)
                            {
                                array_push(_whiteList, 9455);
                                scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList, false);
                            }
                        }
                        
                        for (var _x = -3; _x < 2; _x++)
                        {
                            for (var _y = -1; _y < 3; _y++)
                            {
                                if (_y != -1)
                                    scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Free");
                                
                                scr_dungeonObjectInTileDestroy(arg0, arg1.X + _x, arg1.Y + _y, "o_light_wall", false);
                            }
                        }
                    }
                }
                
                break;
            
            case "big_and_big":
                for (var _y = -2; _y < 3; _y++)
                    scr_dungeonObjectInTileAllDestroy(arg0, arg1.X, arg1.Y + _y, _whiteList, !arg4);
                
                for (var _y = 0; _y < 3; _y++)
                {
                    scr_dungeonObjectInTileAdd(arg0, arg1.X, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                    scr_dungeonTileSetClear(arg0, arg1.X, arg1.Y + _y);
                    
                    if (!arg4)
                        scr_dungeonTileSetType(arg0, arg1.X, arg1.Y + _y, "Free");
                }
                
                for (var _x = 0; _x < 1; _x++)
                {
                    scr_dungeonTileSetClear(arg0, arg1.X + _x, arg1.Y - 1, false);
                    scr_dungeonTileSetClear(arg0, arg1.X + _x, arg1.Y - 2, false);
                    scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y - 1, "Collision");
                    scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y - 2, "Collision");
                }
                
                break;
            
            case "big_and_big_cave":
                for (var _x = -3; _x < 3; _x++)
                {
                    for (var _y = -2; _y < 5; _y++)
                    {
                        array_push(_whiteList, 9455);
                        scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList, false);
                    }
                }
                
                for (var _x = -1; _x < 2; _x++)
                {
                    for (var _y = 0; _y < 3; _y++)
                    {
                        scr_dungeonObjectInTileAdd(arg0, arg1.X + _x, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                        scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList);
                    }
                }
                
                for (var _x = -1; _x < 2; _x++)
                {
                    for (var _y = -1; _y < 3; _y++)
                    {
                        if (_y != -1)
                        {
                            scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Free");
                            scr_dungeonObjectInTileAdd(arg0, arg1.X + _x, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                        }
                        
                        scr_dungeonObjectInTileDestroy(arg0, arg1.X + _x, arg1.Y + _y, "o_light_wall", false);
                    }
                }
                
                break;
            
            case "big_and_small":
                for (var _y = -2; _y < 1; _y++)
                {
                    scr_dungeonObjectInTileAllDestroy(arg0, arg1.X, arg1.Y + _y, _whiteList);
                    scr_dungeonTileSetType(arg0, arg1.X, arg1.Y + _y, "Collision");
                }
                
                for (var _x = 0; _x < 1; _x++)
                {
                    scr_dungeonTileSetClear(arg0, arg1.X + _x, arg1.Y - 1, false);
                    scr_dungeonTileSetClear(arg0, arg1.X + _x, arg1.Y - 2, false);
                    scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y, "Free");
                }
                
                break;
            
            case "big_and_mid":
                for (var _y = -2; _y < 2; _y++)
                    scr_dungeonObjectInTileAllDestroy(arg0, arg1.X, arg1.Y + _y, _whiteList);
                
                break;
            
            case "mid_and_mid":
                for (var _y = -2; _y < 2; _y++)
                {
                    scr_dungeonObjectInTileAllDestroy(arg0, arg1.X, arg1.Y + _y, _whiteList, !arg4);
                    scr_dungeonObjectInTileAdd(arg0, arg1.X, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                }
                
                if (!arg4)
                {
                    for (var _y = 0; _y < 2; _y++)
                        scr_dungeonTileSetType(arg0, arg1.X, arg1.Y + _y, "Free");
                }
                
                for (var _x = 0; _x < 1; _x++)
                {
                    scr_dungeonTileSetClear(arg0, arg1.X + _x, arg1.Y - 1, false);
                    scr_dungeonTileSetClear(arg0, arg1.X + _x, arg1.Y - 2, false);
                    scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y - 1, "Collision");
                    scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y - 2, "Collision");
                }
                
                break;
            
            case "small_and_small":
                for (var _y = -2; _y < 1; _y++)
                {
                    scr_dungeonObjectInTileAllDestroy(arg0, arg1.X, arg1.Y + _y, _whiteList);
                    scr_dungeonTileSetType(arg0, arg1.X, arg1.Y + _y, "Collision");
                }
                
                scr_dungeonTileSetType(arg0, arg1.X, arg1.Y, "Free");
                break;
        }
    }
    
    if (_isVertical)
    {
        switch (arg3)
        {
            case "secret":
                var _isCave = settings.DungeonType == "Cave";
                
                if (!_isCave)
                {
                    for (var _y = 0; _y < 2; _y++)
                    {
                        for (var _x = -1; _x < 2; _x++)
                        {
                            scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList);
                            scr_dungeonTileSetClear(arg0, arg1.X + _x, arg1.Y + _y, false);
                        }
                    }
                }
                else
                {
                    if (arg2 == "north")
                    {
                        for (var _y = 0; _y < 4; _y++)
                        {
                            for (var _x = -2; _x < 5; _x++)
                                scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList, false);
                        }
                        
                        for (var _y = 0; _y < 4; _y++)
                        {
                            for (var _x = 0; _x < 3; _x++)
                            {
                                scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Free");
                                scr_dungeonObjectInTileDestroy(arg0, arg1.X + _x, arg1.Y + _y, "o_light_wall", false);
                                scr_dungeonObjectInTileAdd(arg0, arg1.X + _x, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                            }
                        }
                        
                        scr_dungeonObjectInTileAdd(arg0, arg1.X + 1, arg1.Y + 1, new ctr_objectStruct("o_cavesprite03"));
                    }
                    
                    if (arg2 == "south")
                    {
                        for (var _y = -3; _y < 2; _y++)
                        {
                            for (var _x = -2; _x < 5; _x++)
                                scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList, false);
                        }
                        
                        for (var _y = -3; _y < 1; _y++)
                        {
                            for (var _x = 0; _x < 3; _x++)
                            {
                                scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Free");
                                scr_dungeonObjectInTileDestroy(arg0, arg1.X + _x, arg1.Y + _y, "o_light_wall", false);
                                scr_dungeonObjectInTileAdd(arg0, arg1.X + _x, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                            }
                        }
                        
                        scr_dungeonObjectInTileAdd(arg0, arg1.X + 1, arg1.Y + 1, new ctr_objectStruct("o_cavesprite03"));
                    }
                }
                
                break;
            
            case "big_and_big_up":
            case "big_and_big_down":
                var _startY = (arg3 == "big_and_big_up") ? -1 : 0;
                var _endY = 2;
                
                for (var _y = _startY; _y < _endY; _y++)
                {
                    for (var _x = -1; _x < 4; _x++)
                    {
                        scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList);
                        scr_dungeonObjectInTileAdd(arg0, arg1.X + _x, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                        scr_dungeonTileSetClear(arg0, arg1.X + _x, arg1.Y + _y);
                        scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Collision");
                    }
                }
                
                if (arg3 == "big_and_big_up")
                {
                    for (var _y = _startY; _y < _endY; _y++)
                    {
                        scr_dungeonTileSetClear(arg0, arg1.X - 1, arg1.Y + _y, false);
                        scr_dungeonTileSetClear(arg0, arg1.X + 3, arg1.Y + _y, false);
                        scr_dungeonTileSetClear(arg0, arg1.X + 4, arg1.Y + _y, false);
                        
                        if (!arg4)
                        {
                            scr_dungeonTileSetType(arg0, arg1.X, arg1.Y + _y, "Free");
                            scr_dungeonTileSetType(arg0, arg1.X + 1, arg1.Y + _y, "Free");
                            scr_dungeonTileSetType(arg0, arg1.X + 2, arg1.Y + _y, "Free");
                        }
                    }
                }
                else
                {
                    for (var _y = _startY; _y < _endY; _y++)
                    {
                        scr_dungeonTileSetClear(arg0, arg1.X - 1, arg1.Y + _y, false);
                        scr_dungeonTileSetClear(arg0, arg1.X + 3, arg1.Y + _y, false);
                        scr_dungeonTileSetClear(arg0, arg1.X + 4, arg1.Y + _y, false);
                        
                        if (!arg4)
                        {
                            scr_dungeonTileSetType(arg0, arg1.X, arg1.Y + _y, "Free");
                            scr_dungeonTileSetType(arg0, arg1.X + 1, arg1.Y + _y, "Free");
                            scr_dungeonTileSetType(arg0, arg1.X + 2, arg1.Y + _y, "Free");
                        }
                    }
                }
                
                break;
            
            case "big_and_big_cave_up":
            case "big_and_big_cave_down":
                if (arg3 == "big_and_big_cave_up")
                {
                    for (var _y = -3; _y < 2; _y++)
                    {
                        for (var _x = -2; _x < 5; _x++)
                        {
                            scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList, false);
                            scr_dungeonObjectInTileAdd(arg0, arg1.X + _x, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                        }
                    }
                }
                else
                {
                    for (var _y = 0; _y < 4; _y++)
                    {
                        for (var _x = -2; _x < 5; _x++)
                        {
                            scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList, false);
                            scr_dungeonObjectInTileAdd(arg0, arg1.X + _x, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                        }
                    }
                }
                
                if (arg3 == "big_and_big_cave_up")
                {
                    for (var _y = -2; _y < 2; _y++)
                    {
                        for (var _x = 0; _x < 3; _x++)
                        {
                            scr_dungeonObjectInTileDestroy(arg0, arg1.X + _x, arg1.Y + _y, "o_light_wall", false);
                            scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Free");
                            scr_dungeonObjectInTileAdd(arg0, arg1.X + _x, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                        }
                    }
                }
                else
                {
                    for (var _y = 0; _y < 3; _y++)
                    {
                        for (var _x = 0; _x < 3; _x++)
                        {
                            scr_dungeonObjectInTileDestroy(arg0, arg1.X + _x, arg1.Y + _y, "o_light_wall", false);
                            scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Free");
                            scr_dungeonObjectInTileAdd(arg0, arg1.X + _x, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                        }
                    }
                }
                
                break;
            
            case "big_and_small_up":
            case "big_and_small_down":
                var _startY = (arg3 == "big_and_small_up") ? -1 : 0;
                var _endY = (arg3 == "big_and_small_up") ? 1 : 2;
                
                for (var _y = _startY; _y < _endY; _y++)
                {
                    for (var _x = -1; _x < 2; _x++)
                    {
                        scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList);
                        scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Collision");
                    }
                    
                    scr_dungeonObjectInTileAdd(arg0, arg1.X, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                    scr_dungeonTileSetClear(arg0, arg1.X, arg1.Y + _y);
                }
                
                for (var _y = 0; _y < 2; _y++)
                {
                    scr_dungeonTileSetClear(arg0, arg1.X - 1, arg1.Y + _y, false);
                    scr_dungeonTileSetClear(arg0, arg1.X + 1, arg1.Y + _y, false);
                    scr_dungeonTileSetClear(arg0, arg1.X - 2, arg1.Y + _y, false);
                    scr_dungeonTileSetClear(arg0, arg1.X + 2, arg1.Y + _y, false);
                }
                
                for (var _y = _startY; _y < _endY; _y++)
                    scr_dungeonTileSetType(arg0, arg1.X, arg1.Y + _y, "Free");
                
                break;
            
            case "big_and_mid_up":
            case "big_and_mid_down":
                var _startY = (arg3 == "big_and_mid_up") ? -1 : 0;
                var _endY = (arg3 == "big_and_mid_up") ? 1 : 2;
                
                for (var _y = _startY; _y < _endY; _y++)
                {
                    for (var _x = -1; _x < 3; _x++)
                        scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList);
                    
                    scr_dungeonObjectInTileAdd(arg0, arg1.X, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                    scr_dungeonObjectInTileAdd(arg0, arg1.X + 1, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                    scr_dungeonTileSetClear(arg0, arg1.X, arg1.Y + _y);
                    scr_dungeonTileSetClear(arg0, arg1.X + 1, arg1.Y + _y);
                }
                
                break;
            
            case "mid_and_mid_up":
            case "mid_and_mid_down":
                var _startY = (arg3 == "mid_and_mid_up") ? -1 : 0;
                var _endY = (arg3 == "mid_and_mid_up") ? 1 : 2;
                
                for (var _y = _startY; _y < _endY; _y++)
                {
                    for (var _x = -1; _x < 3; _x++)
                    {
                        scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList);
                        scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Collision");
                    }
                }
                
                for (var _y = _startY; _y < _endY; _y++)
                {
                    for (var _x = 0; _x < 2; _x++)
                    {
                        scr_dungeonObjectInTileAdd(arg0, arg1.X + _x, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                        scr_dungeonTileSetClear(arg0, arg1.X + _x, arg1.Y + _y);
                        
                        if (!arg4)
                            scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Free");
                        else
                            scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Collision");
                    }
                }
                
                break;
            
            case "small_and_small_up":
            case "small_and_small_down":
                var _startY = (arg3 == "small_and_small_up") ? -1 : 0;
                var _endY = (arg3 == "small_and_small_up") ? 2 : 3;
                
                for (var _y = _startY; _y < _endY; _y++)
                {
                    for (var _x = -1; _x < 2; _x++)
                    {
                        scr_dungeonObjectInTileAllDestroy(arg0, arg1.X + _x, arg1.Y + _y, _whiteList);
                        scr_dungeonTileSetType(arg0, arg1.X + _x, arg1.Y + _y, "Collision");
                    }
                    
                    scr_dungeonObjectInTileAdd(arg0, arg1.X, arg1.Y + _y, new ctr_objectStruct("o_free_place"));
                    scr_dungeonTileSetClear(arg0, arg1.X, arg1.Y + _y);
                    scr_dungeonTileSetType(arg0, arg1.X, arg1.Y + _y, "Free");
                }
                
                break;
        }
    }
}
