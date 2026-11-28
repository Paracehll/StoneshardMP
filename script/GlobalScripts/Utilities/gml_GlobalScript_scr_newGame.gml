function scr_newGame()
{
    scr_sessionDataInit();
    
    if (!global.is_load_game && !global.prologueTransition)
    {
        if (ds_map_find_value(global.slotsMap, "lastCharacter") != "N/A")
        {
            ds_map_set(global.slotsMap, "lastCharacter", "N/A");
            ds_map_set(global.slotsMap, "lastSave", "N/A");
            scr_slotsMapSave(global.slotsMap);
        }
    }
}
