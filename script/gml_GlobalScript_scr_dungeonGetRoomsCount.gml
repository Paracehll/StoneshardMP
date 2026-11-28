function scr_dungeonGetRoomsCount(arg0, arg1)
{
    if (o_dungeon_controller.isCustomLoad)
        exit;
    
    var _result = 0;
    var _roomsDropNumber = scr_dungeonGetRoomsDropMap();
    
    if (ds_map_size(_roomsDropNumber) == 0)
        return _result;
    else
        _result = ds_map_find_value(ds_map_find_value(_roomsDropNumber, arg0), arg1);
    
    return _result;
}
