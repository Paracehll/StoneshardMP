if (roomCounterPrevious != -1)
{
    var _room = ds_list_find_value(roomsList, roomCounterPrevious);
    var _roomX = ds_list_find_value(roomsList, roomCounterPrevious + 1);
    var _roomY = ds_list_find_value(roomsList, roomCounterPrevious + 2);
    var _floor = ds_list_find_value(roomsList, roomCounterPrevious + 3);
    scr_drawText(50, 50, "ROOM: " + string(room_get_name(_room)) + "\n" + "GLOBAL X: " + string(_roomX) + "\n" + "GLOBAL Y: " + string(_roomY) + "\n" + "FLOOR: " + string(_floor), 16777215, 0, 0, global.f_dmg, 1, 1);
}
