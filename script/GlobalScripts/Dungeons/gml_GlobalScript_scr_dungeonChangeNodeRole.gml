function scr_dungeonChangeNodeRole(arg0, arg1, arg2)
{
    var _room = ds_map_find_value(arg0, arg1);
    var _filter = [!__is_undefined(ds_map_find_value(_room, "north")), !__is_undefined(ds_map_find_value(_room, "west")), !__is_undefined(ds_map_find_value(_room, "east")), !__is_undefined(ds_map_find_value(_room, "south"))];
    var _struct = scr_dungeonGetRandomRoomStructByRole(arg2, true, _filter);
    ds_map_set(_room, "struct", _struct);
    ds_map_set(_room, "role", arg2);
}
