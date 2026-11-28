var _room = roomsArray[roomsIndex];
var _roomName = string_replace(room_get_name(_room), "r_", "");
__show_debug_message("ROOM GOTO " + _roomName);
roomsIndex++;

if (roomsIndex == roomsArrayLength)
    roomsIndex = 0;

with (o_time_controller)
    scr_console_room([_roomName]);

alarm[0] = room_speed * 5;
