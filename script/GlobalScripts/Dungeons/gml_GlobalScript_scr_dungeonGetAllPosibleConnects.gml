function scr_dungeonGetAllPosibleConnects(arg0)
{
    var _size = array_length(arg0);
    var _allFreeConnect = array_create(0);
    
    for (var i = 0; i < _size; i++)
    {
        var _room = arg0[i];
        var _freeDirectArray = scr_dungeonGetFreeConnector(_room);
        var arraySize = array_length(_freeDirectArray);
        
        for (var k = 0; k < arraySize; k++)
            array_push(_allFreeConnect, [_room, _freeDirectArray[k]]);
    }
    
    return _allFreeConnect;
}
