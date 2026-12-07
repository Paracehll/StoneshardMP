function scr_dungeonConnectRoom(arg0, arg1, arg2, arg3, arg4 = true)
{
    scr_dungeonFindDeleteTag(arg0, arg2);
    scr_dungeonFindDeleteTag(arg1, arg3);
    var _connectDirection = arg2.Type;
    var _isSouthOrEast = _connectDirection == "south" || _connectDirection == "east";
    var _isHorizontal = _connectDirection == "west" || _connectDirection == "east";
    var _isVertical = _connectDirection == "south" || _connectDirection == "north";
    var _connectA = _isSouthOrEast ? arg2 : arg3;
    var _connectB = _isSouthOrEast ? arg3 : arg2;
    var _roomA = _isSouthOrEast ? arg0 : arg1;
    var _roomB = _isSouthOrEast ? arg1 : arg0;
    var _isSecretRoom = arg2.IsSecret || arg3.IsSecret;
    var _isCave = settings.DungeonType == "Cave";
    var _connectBigVerDown = scr_dungeonGetWallsPreset("connectBigVerDown");
    var _connectBigHorDown = scr_dungeonGetWallsPreset("connectBigHorDown");
    var _connectBigVerUp = scr_dungeonGetWallsPreset("connectBigVerUp");
    var _connectBigHorUp = scr_dungeonGetWallsPreset("connectBigHorUp");
    var _wall = scr_dungeonGetWallsPreset("wall");
    var _wallBottom = scr_dungeonGetWallsPreset("wallBottom");
    var _doorHor = scr_dungeonGetDoorsPreset("doorHor", arg0, arg1);
    var _doorVer = scr_dungeonGetDoorsPreset("doorVer", arg0, arg1);
    var _doorHorDouble = scr_dungeonGetDoorsPreset("doorHorDouble", arg0, arg1);
    var _doorVerDouble = scr_dungeonGetDoorsPreset("doorVerDouble", arg0, arg1);
    var _doorOffsetX = 0;
    var _doorOffsetY = 0;
    var _connectType = scr_dungeonGetConnectType(_connectA.Size, _connectB.Size);
    
    if (_isVertical)
    {
        if (!_isCave)
        {
            var _crossingTiles = scr_dungeonGetRoomCrossing(_roomA, _roomB);
            var _crossingSize = array_length(_crossingTiles);
            
            for (var i = 0; i < _crossingSize; i++)
            {
                var _coord = _crossingTiles[i];
                scr_dungeonBlackWallsDestroy(_roomA, _coord.x, _coord.y, _isSecretRoom);
            }
        }
    }
    
    if (_isSecretRoom)
    {
        if (!_connectA.IsSecret)
            scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "secret");
        else
            scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "secret");
        
        exit;
    }
    
    switch (_connectType)
    {
        case "big_and_big":
            if (_isHorizontal)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "big_and_big");
                scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "big_and_big");
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 2, new ctr_objectStruct(_wall, 0, 0, 15));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 2, new ctr_objectStruct(_wall, 0, 0, 16));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 9));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 10));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 1, new ctr_objectStruct(_connectBigVerUp, 0, 10));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y + 2, new ctr_objectStruct(_connectBigVerDown, 0, 26));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct("o_trap_marker_1x3"));
            }
            
            if (_isVertical)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "big_and_big_up");
                scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "big_and_big_down");
                
                for (var _y = -1; _y < 2; _y++)
                {
                    scr_dungeonTileSetClear(_roomB, _connectB.X - 1, _connectB.Y + _y, false);
                    scr_dungeonTileSetClear(_roomB, _connectB.X - 2, _connectB.Y + _y, false);
                    scr_dungeonTileSetClear(_roomB, _connectB.X - 3, _connectB.Y + _y, false);
                    scr_dungeonTileSetClear(_roomB, _connectB.X + 4, _connectB.Y + _y, false);
                    scr_dungeonTileSetClear(_roomB, _connectB.X + 5, _connectB.Y + _y, false);
                    scr_dungeonTileSetClear(_roomB, _connectB.X + 6, _connectB.Y + _y, false);
                }
                
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X - 1, _connectA.Y, new ctr_objectStruct(_wall, 0, 0, 3, 1, 1, "Wall", 
                {
                    visible: false
                }));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X + 3, _connectA.Y, new ctr_objectStruct(_wall, 0, 0, 4, 1, 1, "Wall", 
                {
                    visible: false
                }));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 2, 1, 1, "Wall", 
                {
                    visible: false
                }));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 3, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 1, 1, 1, "Wall", 
                {
                    visible: false
                }));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X - 1, _connectA.Y - 1, new ctr_objectStruct(_connectBigHorUp));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y, new ctr_objectStruct(_connectBigHorDown));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct("o_trap_marker_3x1"));
                
                if (_connectA.HasCorridor || _connectB.HasCorridor)
                {
                    if (_connectDirection == "north")
                    {
                        scr_dungeonTileSetClear(_roomA, _connectA.X, _connectA.Y, true);
                        scr_dungeonTileSetClear(_roomA, _connectA.X + 1, _connectA.Y, true);
                        scr_dungeonTileSetClear(_roomA, _connectA.X + 2, _connectA.Y, true);
                        scr_dungeonObjectInTileAdd(_roomA, _connectA.X - 1, _connectA.Y, new ctr_objectStruct(_wall, 0, 0, 5));
                        scr_dungeonObjectInTileAdd(_roomA, _connectA.X + 3, _connectA.Y, new ctr_objectStruct(_wall, 0, 0, 6));
                    }
                    else
                    {
                        scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y - 1, new ctr_objectStruct(_wall, 0, 0, 5));
                        scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 3, _connectB.Y - 1, new ctr_objectStruct(_wall, 0, 0, 6));
                        wallgrid_add((_roomB.X + _connectB.X) - 1, _roomB.Y + _connectB.Y, 1);
                        wallgrid_add(_roomB.X + _connectB.X + 3, _roomB.Y + _connectB.Y, 1);
                    }
                }
            }
            
            break;
        
        case "big_and_big_cave":
            if (_isHorizontal)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "big_and_big_cave");
                scr_dungeonCleanUpPassage(_roomB, _connectB, scr_dungeonGetMirrowDirection(_connectDirection, true), "big_and_big_cave");
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y + 1, new ctr_objectStruct("o_cavesprite03"));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y + 1, new ctr_objectStruct("o_cavesprite03"));
            }
            
            if (_isVertical)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "big_and_big_cave_up");
                scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "big_and_big_cave_down");
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X + 1, _connectA.Y - 1, new ctr_objectStruct("o_cavesprite03"));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 1, _connectB.Y + 1, new ctr_objectStruct("o_cavesprite03"));
            }
            
            break;
        
        case "big_and_small":
            if (_isHorizontal)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "big_and_small");
                scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "big_and_small");
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 2, new ctr_objectStruct(_wall, 0, 0, 15));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 2, new ctr_objectStruct(_wall, 0, 0, 16));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 9));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 10));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct(_wall, 0, 0, 2));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 1));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct("o_free_place"));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct("o_free_place"));
                scr_dungeonTileSetClear(_roomA, _connectA.X, _connectA.Y);
                scr_dungeonTileSetClear(_roomB, _connectB.X, _connectB.Y);
                
                if (arg4)
                {
                    if (_connectDirection == "west")
                        scr_dungeonTileSetClear(_roomB, _connectB.X, _connectB.Y, false);
                    else
                        scr_dungeonTileSetClear(_roomA, _connectA.X, _connectA.Y, false);
                }
                else if (_connectDirection == "west")
                {
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct("o_trap_marker_1x1"));
                }
                else
                {
                    scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct("o_trap_marker_1x1"));
                }
            }
            
            if (_isVertical)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "big_and_small_up");
                scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "big_and_small_down");
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X - 1, _connectA.Y - 1, new ctr_objectStruct(_wall, 0, 0, 1));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X + 1, _connectA.Y - 1, new ctr_objectStruct(_wall, 0, 0, 2));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 16));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 1, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 15));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 10));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 1, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 9));
                scr_dungeonTileSetClear(_roomA, _connectA.X, _connectA.Y);
                scr_dungeonTileSetClear(_roomB, _connectB.X, _connectB.Y);
                
                if (_connectDirection == "south")
                {
                    if (arg4)
                    {
                        scr_dungeonTileSetClear(_roomA, _connectA.X, _connectA.Y, false);
                        scr_dungeonTileSetClear(_roomB, _connectB.X, _connectB.Y, false);
                    }
                    else
                    {
                        scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y + 1, new ctr_objectStruct("o_trap_marker_1x1"));
                    }
                }
                else if (arg4)
                {
                    scr_dungeonTileSetClear(_roomB, _connectB.X, _connectB.Y + 1, false);
                }
                else
                {
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y + 1, new ctr_objectStruct("o_trap_marker_1x1"));
                }
                
                if (_connectA.HasCorridor)
                {
                    scr_dungeonTileSetClear(_roomA, _connectA.X, _connectA.Y, true);
                    scr_dungeonTileSetClear(_roomA, _connectA.X + 1, _connectA.Y, true);
                    scr_dungeonObjectInTileAdd(_roomA, _connectA.X - 1, _connectA.Y, new ctr_objectStruct(_wall, 0, 0, 5));
                    scr_dungeonObjectInTileAdd(_roomA, _connectA.X + 1, _connectA.Y, new ctr_objectStruct(_wall, 0, 0, 6));
                }
                
                if (_connectB.HasCorridor)
                {
                    scr_dungeonTileSetClear(_roomB, _connectB.X, _connectB.Y, true);
                    scr_dungeonTileSetClear(_roomB, _connectB.X + 1, _connectB.Y, true);
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 5));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 1, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 6));
                }
            }
            
            break;
        
        case "big_and_mid":
            if (_isHorizontal)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "big_and_mid");
                scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "big_and_mid");
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 2, new ctr_objectStruct(_wall, 0, 0, 15));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 2, new ctr_objectStruct(_wall, 0, 0, 16));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 9, 1, 1, "Wall", 
                {
                    checkWoodWall: true
                }));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 10, 1, 1, "Wall", 
                {
                    checkWoodWall: true
                }));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y + 1, new ctr_objectStruct(_wall, 0, 0, 2));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y + 1, new ctr_objectStruct(_wall, 0, 0, 1));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y + 1, new ctr_objectStruct("o_free_place"));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y + 1, new ctr_objectStruct("o_free_place"));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct("o_free_place"));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct("o_free_place"));
                scr_dungeonTileSetClear(_roomA, _connectA.X, _connectA.Y);
                scr_dungeonTileSetClear(_roomB, _connectB.X, _connectB.Y);
                scr_dungeonTileSetClear(_roomA, _connectA.X, _connectA.Y + 1);
                scr_dungeonTileSetClear(_roomB, _connectB.X, _connectB.Y + 1);
            }
            
            if (_isVertical)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "big_and_mid_up");
                scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "big_and_mid_down");
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X - 1, _connectA.Y - 1, new ctr_objectStruct(_wall, 0, 0, 1));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X + 2, _connectA.Y - 1, new ctr_objectStruct(_wall, 0, 0, 2));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 16));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 2, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 15));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 10));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 2, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 9));
                scr_dungeonTileSetClear(_roomA, _connectA.X, _connectA.Y);
                scr_dungeonTileSetClear(_roomB, _connectB.X, _connectB.Y);
                scr_dungeonTileSetClear(_roomA, _connectA.X + 1, _connectA.Y);
                scr_dungeonTileSetClear(_roomB, _connectB.X + 1, _connectB.Y);
            }
            
            break;
        
        case "mid_and_mid":
            if (_isHorizontal)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "mid_and_mid");
                scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "mid_and_mid");
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y + 1, new ctr_objectStruct(_wall, 0, 0, 2));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y + 1, new ctr_objectStruct(_wall, 0, 0, 1));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y + 1, new ctr_objectStruct("o_free_place"));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y + 1, new ctr_objectStruct("o_free_place"));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct("o_free_place"));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct("o_free_place"));
                
                if (arg4)
                {
                    scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 2, new ctr_objectStruct(_wall, 0, 0, 4));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 2, new ctr_objectStruct(_wall, 0, 0, 3));
                    scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 1, 1, 1, "Wall"));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 2, 1, 1, "Wall"));
                }
                else
                {
                    scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 2, new ctr_objectStruct(_wall, 0, 0, 15));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 2, new ctr_objectStruct(_wall, 0, 0, 16));
                    scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 9, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 10, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                    
                    if (_connectDirection == "west")
                        scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct("o_trap_marker_1x2"));
                    else
                        scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct("o_trap_marker_1x2"));
                }
            }
            
            if (_isVertical)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "mid_and_mid_up");
                scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "mid_and_mid_down");
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X - 1, _connectA.Y - 1, new ctr_objectStruct(_wall, 0, 0, 1));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X + 2, _connectA.Y - 1, new ctr_objectStruct(_wall, 0, 0, 2));
                
                if (arg4)
                {
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 3));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 2, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 4));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 2, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 2, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 1, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                }
                else
                {
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 16));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 2, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 15));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 10, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 2, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 9, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct("o_trap_marker_2x1"));
                }
            }
            
            break;
        
        case "mid_and_small":
        case "small_and_small":
            if (_isHorizontal)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "small_and_small");
                scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "small_and_small");
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct(_wall, 0, 0, 2));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 1));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y + 1, new ctr_objectStruct("o_free_place"));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y + 1, new ctr_objectStruct("o_free_place"));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct("o_free_place"));
                scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct("o_free_place"));
                
                if (arg4)
                {
                    var _targetConnect = (_connectDirection == "west") ? _connectB : _connectA;
                    scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 2, new ctr_objectStruct(_wall, 0, 0, 4));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 2, new ctr_objectStruct(_wall, 0, 0, 3));
                    scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 1, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 2, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                }
                else
                {
                    scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 2, new ctr_objectStruct(_wall, 0, 0, 15));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 2, new ctr_objectStruct(_wall, 0, 0, 16));
                    scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 9, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y - 1, new ctr_objectStruct(_wallBottom, 0, 0, 10, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                    var _trap = (_connectType == "small_and_small") ? "o_trap_marker_1x1" : "o_trap_marker_1x2";
                    
                    if (_connectDirection == "west")
                        scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct(_trap));
                    else
                        scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct(_trap));
                }
            }
            
            if (_isVertical)
            {
                scr_dungeonCleanUpPassage(_roomA, _connectA, _connectDirection, "small_and_small_up");
                scr_dungeonCleanUpPassage(_roomB, _connectB, _connectDirection, "small_and_small_down");
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X - 1, _connectA.Y - 1, new ctr_objectStruct(_wall, 0, 0, 1));
                scr_dungeonObjectInTileAdd(_roomA, _connectA.X + 1, _connectA.Y - 1, new ctr_objectStruct(_wall, 0, 0, 2));
                
                if (arg4)
                {
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 3));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 1, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 4));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 2, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 1, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 1, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                }
                else
                {
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 16));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 1, _connectB.Y, new ctr_objectStruct(_wall, 0, 0, 15));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X - 1, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 10, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X + 1, _connectB.Y + 1, new ctr_objectStruct(_wallBottom, 0, 0, 9, 1, 1, "Wall", 
                    {
                        checkWoodWall: true
                    }));
                    scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct("o_trap_marker_1x1"));
                }
            }
            
            break;
    }
    
    if (arg4)
    {
        var _targetConnect = _connectA.HasDoor ? _connectA : _connectB;
        var _targetRoom = _connectA.HasDoor ? _roomA : _roomB;
        var _doorOffset = scr_dungeonGetDoorOffset(_connectType, _connectDirection, _roomA, _roomB);
        _doorOffsetX = _doorOffset.x;
        _doorOffsetY = _doorOffset.y;
        
        switch (_connectType)
        {
            case "big_and_small":
                if (_isHorizontal)
                {
                    if (_connectDirection == "west")
                        scr_dungeonObjectInTileAdd(_roomB, _connectB.X, _connectB.Y, new ctr_objectStruct(_doorHor, _doorOffsetX, _doorOffsetY, 0, 1, 1, "Door"));
                    else
                        scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct(_doorHor, _doorOffsetX, _doorOffsetY, 0, 1, 1, "Door"));
                }
                
                if (_isVertical)
                {
                    if (_connectDirection == "south")
                        scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct(_doorVer, _doorOffsetX, _doorOffsetY + 26, 0, 1, 1, "Door"));
                    else
                        scr_dungeonObjectInTileAdd(_roomA, _connectA.X, _connectA.Y, new ctr_objectStruct(_doorVer, _doorOffsetX, _doorOffsetY, 0, 1, 1, "Door"));
                }
                
                break;
            
            case "mid_and_mid":
                if (_isHorizontal)
                    scr_dungeonObjectInTileAdd(_targetRoom, _targetConnect.X, _targetConnect.Y, new ctr_objectStruct(_doorHorDouble, _doorOffsetX + 26, _doorOffsetY, 0, 1, 1, "Door"));
                
                if (_isVertical)
                    scr_dungeonObjectInTileAdd(_targetRoom, _targetConnect.X, _targetConnect.Y, new ctr_objectStruct(_doorVerDouble, _doorOffsetX, _doorOffsetY, 0, 1, 1, "Door"));
                
                break;
            
            case "mid_and_small":
            case "small_and_small":
                if (_isHorizontal)
                    scr_dungeonObjectInTileAdd(_targetRoom, _targetConnect.X, _targetConnect.Y, new ctr_objectStruct(_doorVer, _doorOffsetX, _doorOffsetY, 0, 1, 1, "Door"));
                
                if (_isVertical)
                    scr_dungeonObjectInTileAdd(_targetRoom, _targetConnect.X, _targetConnect.Y, new ctr_objectStruct(_doorHor, _doorOffsetX, _doorOffsetY + 26, 0, 1, 1, "Door"));
                
                break;
        }
    }
}
