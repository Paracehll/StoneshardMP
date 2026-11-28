alarm[0] = alarmDelay;
roomCounterPrevious = roomCounter;
roomCounter += roomCounterStep;
var _room = ds_list_find_value(roomsList, roomCounterPrevious);
var _roomX = ds_list_find_value(roomsList, roomCounterPrevious + 1);
var _roomY = ds_list_find_value(roomsList, roomCounterPrevious + 2);
var _floor = ds_list_find_value(roomsList, roomCounterPrevious + 3);
__show_debug_message("[ROOM STRESS-TESTER] ROOM: " + string(room_get_name(_room)) + " X: " + string(_roomX) + " Y: " + string(_roomY) + " FLOOR: " + string(_floor));
