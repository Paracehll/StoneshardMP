function scr_locationRoomPresetEntityMapInit()
{
    if (global.is_load_game)
    {
        global.locationsRoomsDataMap = ds_map_find_value(global.saveDataMap, "locationsRoomsDataMap");
    }
    else
    {
        global.locationsRoomsDataMap = __dsDebuggerMapCreate();
        ds_map_add_map(global.saveDataMap, "locationsRoomsDataMap", global.locationsRoomsDataMap);
    }
}
