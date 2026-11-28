function scr_dungeonGetQuestRoomNumber()
{
    var _currentFloor = scr_dungeonGetCurrentFloorNumber();
    var _questRoom = scr_globaltile_dungeon_get("dungeon_questFloor");
    var _questArray = string_split(_questRoom, "<", false, 100);
    var _roomCount = 0;
    var _size = array_length(_questArray);
    
    for (var i = 0; i < _size; i++)
    {
        if (_questArray[i] == _currentFloor)
            _roomCount++;
    }
    
    return _roomCount;
}
