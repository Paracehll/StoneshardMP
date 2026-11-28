function scr_dungeonCheckRoomsPassability(arg0)
{
    var _exitEnter = scr_dungeonGetEnterExit(settings);
    var _enter = _exitEnter[0];
    var _result = true;
    var _resultArray = array_create(0);
    var _size = array_length(arg0);
    
    for (var i = 0; i < _size; i++)
    {
        var _room = arg0[i];
        var _roomCollision = scr_dungeonGetRoomFreeCollision(_room);
        var _collisionPath = scrIsPossiblePath(_enter.x, _enter.y, _roomCollision.x, _roomCollision.y);
        var _collisionPathTxt = _collisionPath ? "OK" : "FAIL";
        _result &= _collisionPath;
        array_push(_resultArray, _collisionPathTxt);
    }
    
    return [_resultArray, _result];
}
