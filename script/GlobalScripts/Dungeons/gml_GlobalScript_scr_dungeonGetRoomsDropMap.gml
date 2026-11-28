function scr_dungeonGetRoomsDropMap(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (!(0 || global.playerGridX == -4))
    {
        if (scr_globaltile_dungeon_get("roomsDropMap", arg0, arg1) == -4)
            scr_globaltile_dungeon_set_map("roomsDropMap", __dsDebuggerMapCreate(), arg0, arg1);
    }
    
    return (0 || global.playerGridX == -4) ? global.dungeonRoomsDropNumberMap : scr_globaltile_dungeon_get("roomsDropMap", arg0, arg1);
}
