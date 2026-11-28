function scr_dungeonCreateEdgeRoom(arg0, arg1, arg2, arg3, arg4 = true, arg5 = false)
{
    if (arg0 <= 0)
        return true;
    
    var _successArray = array_create(arg0, false);
    var _roomArray = scr_dungeonGetRoomsByRole(floorGraph, arg2);
    
    if (arg5)
    {
        var _farthestRoomNode = ds_map_find_value(floorGraph, scr_dungeonGetFarthestRoom(floorGraph));
        array_insert(_roomArray, 0, _farthestRoomNode);
    }
    
    var _allFreeConnect = scr_dungeonGetAllPosibleConnects(_roomArray);
    var _size = array_length(_allFreeConnect);
    
    for (var i = 0; i < arg0; i++)
    {
        var _tryWelding = false;
        var _roomName = arg3 + "_" + string(i);
        var _edgeNode = scr_dungeonCreateRoomNode(floorGraph, _roomName, arg1);
        
        for (var k = 0; k < _size; k++)
        {
            _size = array_length(_allFreeConnect);
            
            if (array_length(_allFreeConnect) == 0)
                break;
            
            var _rnd = irandom_range(0, _size - 1);
            var _node = _allFreeConnect[_rnd];
            array_delete(_allFreeConnect, _rnd, 1);
            _tryWelding = scr_dungeonWeldingTwoRooms(_node[0], _node[1], _edgeNode, arg4);
            
            if (_tryWelding)
            {
                _successArray[i] = true;
                scr_dungeonAddRoomEdge(floorGraph, ds_map_find_value(_node[0], "name"), _node[1], _roomName, true);
                break;
            }
        }
    }
    
    var _result = true;
    var _resultSize = array_length(_successArray);
    
    for (var _resultCount = 0; _resultCount < _resultSize; _resultCount++)
    {
        if (_successArray[_resultCount] == false)
            return false;
    }
    
    return true;
}
