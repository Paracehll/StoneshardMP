function scr_locationRoomGenerateTag()
{
    var _roomTag = "N/A";
    
    if (instance_exists(o_biome_controller))
        _roomTag = scr_locationRoomGenerateTagGlobal();
    else if (instance_exists(o_dungeon_controller))
        _roomTag = scr_locationRoomGenerateTagDungeon(global.locationFloor);
    else if (instance_exists(o_house_controller))
        _roomTag = scr_locationRoomGenerateTagRoom(room);
    
    return _roomTag;
}
