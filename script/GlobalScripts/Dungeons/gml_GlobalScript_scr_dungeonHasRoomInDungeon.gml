function scr_dungeonHasRoomInDungeon(arg0)
{
    var _roomsNamesMap = scr_dungeonGetRoomsDropCurrentMap();
    return ds_map_exists(_roomsNamesMap, arg0);
}
