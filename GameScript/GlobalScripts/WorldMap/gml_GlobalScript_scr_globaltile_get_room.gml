function scr_globaltile_get_room(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return -1;
    
    return __asset_get_index(scr_globaltile_get("room_type", arg0, arg1, "N/A"));
}
