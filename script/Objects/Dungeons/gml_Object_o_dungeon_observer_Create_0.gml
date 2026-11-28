if (instance_number(o_dungeon_observer) > 1)
{
    instance_destroy();
    exit;
}

if (global.uniqueElement != -4)
{
    global.uniqueElement = __dsDebuggerMapDestroy(global.uniqueElement);
    global.uniqueElementArhive = __dsDebuggerMapDestroy(global.uniqueElementArhive);
}

collectionOfStatistics = false;
isRestartGeneration = false;
restartValuesArray = array_create(0);
canDrawStatistic = false;
numberOfRestart = 0;
numberOfBadRestart = 0;
restartCount = 0;
settinsArray = array_create(0);
startTime = get_timer();
currentFloor = scr_dungeonGetCurrentFloorNumber();
extraHub = 0;

CreateUniqueObject = function(arg0)
{
    if (global.uniqueElement == -4 || global.uniqueElementArhive == -4)
        scr_dungeonGetRoomPackInfo(arg0);
    
    var _roomsArraySize = array_length(arg0);
    
    for (var i = 0; i < _roomsArraySize; i++)
    {
        var _rooms = arg0[i].Rooms;
        var _role = arg0[i].Role;
        var _parsingRooms = scr_dungeonGetRoomArray(_rooms, _role);
        scr_dungeonCreateSessionList(_role, _parsingRooms);
    }
};

ShowStatistic = function()
{
    var _minmaxTime = scr_hoverCalculateMinMaxTime(restartValuesArray);
    var _roomsDropNumber = scr_dungeonGetRoomsDropMap();
    var _staticRoomArray = array_create(0);
    var _size = ds_map_size(_roomsDropNumber);
    var _key = ds_map_find_first(_roomsDropNumber);
    scr_console_output_list("Restart numbers: " + string(_minmaxTime.iteration), 32768);
    scr_console_output_list("   mix: " + string(_minmaxTime.min), 32768);
    scr_console_output_list("   max: " + string(_minmaxTime.max), 32768);
    scr_console_output_list("   average: " + string(_minmaxTime.average), 32768);
    
    for (var i = 0; i < _size; i++)
    {
        var _roleStruct = 
        {
            name: _key,
            rooms: []
        };
        var _sizeRoom = ds_map_size(ds_map_find_value(_roomsDropNumber, _key));
        var _keyRoom = ds_map_find_first(ds_map_find_value(_roomsDropNumber, _key));
        
        for (var j = 0; j < _sizeRoom; j++)
        {
            array_push(_roleStruct.rooms, 
            {
                name: _keyRoom,
                count: ds_map_find_value(ds_map_find_value(_roomsDropNumber, _key), _keyRoom)
            });
            _keyRoom = ds_map_find_next(ds_map_find_value(_roomsDropNumber, _key), _keyRoom);
        }
        
        array_sort(_roleStruct.rooms, function(arg0, arg1)
        {
            var name_a = string_lower(arg0.name);
            var name_b = string_lower(arg1.name);
            
            if (name_a < name_b)
                return -1;
            
            if (name_a > name_b)
                return 1;
            
            return 0;
        });
        array_push(_staticRoomArray, _roleStruct);
        _key = ds_map_find_next(_roomsDropNumber, _key);
    }
    
    var _staticRoomArraySize = array_length(_staticRoomArray);
    scr_console_output_list("Rooms statistic", 8421504);
    
    for (var i = 0; i < _staticRoomArraySize; i++)
    {
        scr_console_output_list(_staticRoomArray[i].name, 8421504);
        var _roomArraySize = array_length(_staticRoomArray[i].rooms);
        
        for (var j = 0; j < _roomArraySize; j++)
        {
            var _count = _staticRoomArray[i].rooms[j].count;
            var _color = (_count > 0) ? 8421504 : make_color_rgb(194, 0, 0);
            scr_console_output_list("     " + _staticRoomArray[i].rooms[j].name + ": " + string(_count), _color);
        }
    }
};
