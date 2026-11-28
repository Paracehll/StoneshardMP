function scr_saveDataMapInit()
{
    if (global.is_load_game)
    {
        var _slotDirName = ds_map_find_value(global.slotsMap, "lastCharacter");
        var _saveDirName = ds_map_find_value(global.slotsMap, "lastSave");
        scr_slotLoad(_slotDirName, _saveDirName);
        global.slotLoaded = global.saveDataMap != -4;
        
        if (!global.slotLoaded)
            exit;
    }
    else
    {
        global.saveDataMap = __dsDebuggerMapCreate();
    }
    
    scr_gameDataMapInit();
    scr_characterMapInit();
    scr_skillsMapInit();
    scr_contractsMapInit();
    scr_questsMapInit();
    scr_journalMapInit();
    scr_locationRoomPresetEntityMapInit();
    scr_containersLootMapInit();
    scr_timeMapInit();
    scr_weatherMapInit();
    scr_smokeMapInit();
    scr_fogsMapInit();
    scr_inventoryListInit();
    scr_scrollsListInit();
    scr_randomDebuggerMapInit();
    
    if (!(0 || global.playerGridX == -4))
    {
        scr_globalmapMapInit();
        scr_globalmapFractionInit();
        scr_characterStatsMapInit();
        scr_caravanDataMapInit();
    }
    
    ds_list_copy(global.npc_names, global.npc_names_save);
}
