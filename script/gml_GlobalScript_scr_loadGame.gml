function scr_loadGame()
{
    scr_AbadonedVillageWellCaveReset();
    scr_sessionDataInit();
    var _locationName = ds_map_find_value_ext(global.characterDataMap, "checkpointLocation", "N/A");
    var _locationIndex = __asset_get_index(_locationName);
    roomNext = room_exists(_locationIndex) ? _locationIndex : 131;
    global.HP = scr_atr("HP");
    global.MP = scr_atr("MP");
    global.floor_counter = scr_atr("groundLevel");
}
