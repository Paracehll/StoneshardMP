function scr_console_getroomlist_help()
{
    return [["getroomlist", green], ["Возвращает список комнат которые могут заспавнится в текущем данже", gray]];
}

function scr_console_getroomlist()
{
    if (instance_exists(o_dungeon_controller))
    {
        var _roomArray = o_dungeon_controller.settings.RoomsNumbers.roomsArray;
        var _size = array_length(_roomArray);
        var _roomsArrayList = array_create(0);
        
        for (var i = 0; i < _size; i++)
        {
            var _rooms = _roomArray[i].Rooms;
            var _roomsAraaySize = array_length(_rooms);
            
            for (var k = 0; k < _roomsAraaySize; k++)
                array_push(_roomsArrayList, room_get_name(_rooms[k]));
        }
        
        _size = array_length(_roomsArrayList);
        
        for (var i = 0; i < _size; i += 5)
        {
            var lineString = _roomsArrayList[i];
            
            for (var g = 1; g < 5; g++)
            {
                var newIndex = i + g;
                
                if (newIndex < _size)
                    lineString += ("     " + _roomsArrayList[newIndex]);
            }
            
            scr_console_output_list(lineString, gray);
        }
    }
    else
    {
        scr_console_output_list("Эта команда работает только внутри данжа", red);
        exit;
    }
}
