if (roomCounter == roomsListSize)
{
    __show_debug_message("[ROOM STRESS-TESTER] TEST FINISHED");
    global.isStressTest = false;
    instance_destroy();
}
else
{
    var _room = ds_list_find_value(roomsList, roomCounter);
    var _roomX = ds_list_find_value(roomsList, roomCounter + 1);
    var _roomY = ds_list_find_value(roomsList, roomCounter + 2);
    var _floor = ds_list_find_value(roomsList, roomCounter + 3);
    global.playerGridX = _roomX;
    global.playerGridY = _roomY;
    global.floor_counter = _floor;
    scr_smoothRoomChange(_room, [4], -1);
}
