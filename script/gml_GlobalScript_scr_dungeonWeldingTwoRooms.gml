function scr_dungeonWeldingTwoRooms(arg0, arg1, arg2, arg3 = true)
{
    var _firstRoomStruct = ds_map_find_value(arg0, "struct");
    var _role = ds_map_find_value(arg2, "role");
    
    if (!scr_dungeonIsroomOnTheCanvas(_firstRoomStruct))
        scr_dungeonAddRoomOnCanvas(_firstRoomStruct);
    
    var _secondRoomStruct = ds_map_find_value(arg2, "struct");
    var _rightConnect = scr_dungeonGetConnectByType(arg1, _firstRoomStruct.ConnectorsArray);
    var _isBadRoom = false;
    var _nextConnect = -4;
    
    for (var _attemptCounter = 0; _attemptCounter < 5; _attemptCounter++)
    {
        if (array_length(_rightConnect) == 0 || __is_undefined(_secondRoomStruct))
        {
            var _newStruct = scr_dungeonGetLesslesRoomStructByRole(_role);
            ds_map_set(arg2, "struct", _newStruct);
            _rightConnect = scr_dungeonGetConnectByType(arg1, _firstRoomStruct.ConnectorsArray);
            _secondRoomStruct = ds_map_find_value(arg2, "struct");
        }
        
        if (array_length(_rightConnect) <= 0)
            return false;
        
        var _rnd = irandom_range(0, array_length(_rightConnect) - 1);
        var _currentConnect = _rightConnect[_rnd];
        var _pariedType = scr_dungeonGetMirrowDirection(_currentConnect.Type, true);
        array_delete(_rightConnect, _rnd, 1);
        _nextConnect = scr_dungeonGetRandomConnectorByType(_secondRoomStruct.ConnectorsArray, _pariedType);
        _isBadRoom = !scr_dungeonHasFreeSpace(_firstRoomStruct, _secondRoomStruct, _currentConnect, _nextConnect);
        
        if (isCustomLoad)
            _isBadRoom = false;
        
        if (!_isBadRoom)
        {
            if (_nextConnect != -4)
            {
                if (_role == "crypt_Lever")
                {
                    for (var k = 0; k < UnknownEnum.Value_4; k++)
                    {
                        var _name = scr_dungeonGetNameByIndex(k);
                        var _roleName = ds_map_find_value(arg0, _name);
                        var _roleRoom = ds_map_find_value(floorGraph, _roleName);
                        
                        if (!__is_undefined(_roleRoom))
                        {
                            _role = ds_map_find_value(_roleRoom, "role");
                            
                            if (_role == "Ascent" || _role == "Entrance")
                            {
                                scr_dungeonResetModification(_currentConnect, _secondRoomStruct);
                                return false;
                            }
                        }
                    }
                }
                
                if (ds_map_find_value(arg0, "role") == "Secret")
                {
                    _currentConnect.IsSecret = true;
                    _firstRoomStruct.Type = "Secret";
                }
                
                if (ds_map_find_value(arg2, "role") == "Secret")
                {
                    _nextConnect.IsSecret = true;
                    _secondRoomStruct.Type = "Secret";
                }
                
                scr_dungeonConnectNode(_firstRoomStruct, _secondRoomStruct, _currentConnect, _nextConnect, arg3);
                return true;
            }
        }
        else
        {
            scr_dungeonResetModification(_currentConnect, _secondRoomStruct);
        }
    }
    
    return false;
}

enum UnknownEnum
{
    Value_4 = 4
}
