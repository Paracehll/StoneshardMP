function scr_dungeonConnectNode(arg0, arg1, arg2, arg3, arg4)
{
    var _isSecretRoom = arg2.IsSecret || arg3.IsSecret;
    var _secondRoomCoord = scr_dungeonGetNewRoomCoordinate(arg0, arg1, arg2, arg3, _isSecretRoom);
    var _connectType = scr_dungeonGetConnectType(arg2.Size, arg3.Size);
    var _connectDirection = arg2.Type;
    
    if (arg4)
    {
        arg4 = scr_dungeonGetDoorSpawnShance(_connectType, arg2, arg1);
        var _isHorizontal = _connectDirection == "west" || _connectDirection == "east";
        var _isVertical = _connectDirection == "south" || _connectDirection == "north";
        
        if (arg4)
        {
            switch (_connectType)
            {
                case "big_and_small":
                    if (_isHorizontal)
                    {
                        if (_connectDirection == "west")
                            arg3.HasDoor = true;
                        else
                            arg2.HasDoor = true;
                    }
                    
                    if (_isVertical)
                    {
                        if (_connectDirection == "south")
                            arg2.HasDoor = true;
                        else
                            arg3.HasDoor = true;
                    }
                    
                    break;
                
                case "mid_and_mid":
                    if (_connectDirection == "west")
                        arg3.HasDoor = true;
                    else
                        arg2.HasDoor = true;
                    
                    if (_isVertical)
                        arg3.HasDoor = true;
                    
                    break;
                
                case "mid_and_small":
                case "small_and_small":
                    if (_isHorizontal)
                        arg2.HasDoor = true;
                    
                    if (_isVertical)
                        arg3.HasDoor = true;
                    
                    break;
            }
        }
    }
    
    scr_dungeonAddRoomOnCanvas(arg1);
    arg0.DeleteConector(arg2.Id);
    arg1.DeleteConector(arg3.Id);
}
