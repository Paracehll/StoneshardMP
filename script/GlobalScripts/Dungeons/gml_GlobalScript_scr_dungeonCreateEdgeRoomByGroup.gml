function scr_dungeonCreateEdgeRoomByGroup(arg0, arg1, arg2, arg3 = true)
{
    var _roomNumber = array_length(arg0);
    var _successArray = array_create(_roomNumber, false);
    var _roomArray = scr_dungeonGetRoomsByRole(floorGraph, arg1);
    var _allFreeConnect = scr_dungeonGetAllPosibleConnects(_roomArray);
    var _size = array_length(_allFreeConnect);
    
    for (var i = 0; i < _roomNumber; i++)
    {
        var _tryWelding = false;
        var _roomName = arg2 + "_" + string(i);
        var _role = arg0[i];
        var _edgeNode = scr_dungeonCreateRoomNode(floorGraph, _roomName, _role, scr_dungeonGetLesslesRoomStructByRole(_role));
        
        for (var k = 0; k < _size; k++)
        {
            _size = array_length(_allFreeConnect);
            
            if (_size == 0)
                break;
            
            var _rnd = irandom_range(0, _size - 1);
            var _node = _allFreeConnect[_rnd];
            array_delete(_allFreeConnect, _rnd, 1);
            _tryWelding = scr_dungeonWeldingTwoRoomsWithStruct(_node[0], _edgeNode, arg3);
            
            if (_tryWelding[0])
            {
                _successArray[i] = true;
                scr_dungeonAddRoomEdge(floorGraph, ds_map_find_value(_node[0], "name"), _tryWelding[1], _roomName, true);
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
