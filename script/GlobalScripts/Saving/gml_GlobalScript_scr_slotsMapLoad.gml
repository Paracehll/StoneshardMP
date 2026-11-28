function scr_slotsMapLoad()
{
    var _salt = scr_slotsGetSalt();
    var _slotsMap = scr_dsMapLoad(working_directory + "characters_v1" + "/", "characters.map", _salt, 1);
    
    if (ds_map_empty(_slotsMap))
    {
        __show_debug_message("SLOTS MAP RESTORE (" + (working_directory + "characters_v1" + "/") + ")");
        ds_map_set(_slotsMap, "lastCharacter", "N/A");
        ds_map_set(_slotsMap, "lastSave", "N/A");
        scr_slotsMapSave(_slotsMap);
    }
    
    return _slotsMap;
}
