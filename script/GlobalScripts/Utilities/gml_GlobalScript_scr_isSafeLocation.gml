function scr_isSafeLocation(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    var _roomType = __asset_get_index(scr_globaltile_get("room_type", arg0, arg1));
    return _roomType == 114 || _roomType == 115 || _roomType == 502 || _roomType == 499 || (_roomType == 224 && !scr_dialogue_complete("__brewery_route_ruined")) || _roomType == 244 || _roomType == 198 || _roomType == 142 || _roomType == 143 || _roomType == 507 || _roomType == 508 || _roomType == 191 || _roomType == 200 || _roomType == 113 || (_roomType == 417 && scr_npc_lines_black_tablet_is_ritual_complete()) || _roomType == 172 || _roomType == 199 || _roomType == 232 || _roomType == 233 || _roomType == 257 || _roomType == 636 || _roomType == 635 || _roomType == 640 || _roomType == 195 || _roomType == 647 || _roomType == 630 || _roomType == 1056;
}
