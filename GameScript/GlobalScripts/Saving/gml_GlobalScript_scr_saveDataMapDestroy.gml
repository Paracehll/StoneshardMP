function scr_saveDataMapDestroy()
{
    global.saveDataMap = __dsDebuggerMapDestroy(global.saveDataMap);
    
    if (variable_global_exists("gameDataMap"))
        global.gameDataMap = -4;
    
    if (variable_global_exists("characterDataMap"))
        global.characterDataMap = -4;
    
    if (variable_global_exists("skillsAllDataList"))
        global.skillsAllDataList = -4;
    
    if (variable_global_exists("skillsPanelDataList"))
        global.skillsPanelDataList = -4;
    
    if (variable_global_exists("contractsDatabaseList"))
        global.contractsDatabaseList = -4;
    
    if (variable_global_exists("contractsDataList"))
        global.contractsDataList = -4;
    
    if (variable_global_exists("questsDataMap"))
        global.questsDataMap = -4;
    
    if (variable_global_exists("journalDataMap"))
        global.journalDataMap = -4;
    
    if (variable_global_exists("locationsRoomsDataMap"))
        global.locationsRoomsDataMap = -4;
    
    if (variable_global_exists("locationsFogDataMap"))
        global.locationsFogDataMap = -4;
    
    if (variable_global_exists("containersLootDataMap"))
        global.containersLootDataMap = -4;
    
    if (variable_global_exists("timeDataMap"))
        global.timeDataMap = -4;
    
    if (variable_global_exists("weatherDataMap"))
        global.weatherDataMap = -4;
    
    if (variable_global_exists("smokeDataMap"))
        global.smokeDataMap = -4;
    
    if (variable_global_exists("inventoryDataList"))
        global.inventoryDataList = -4;
    
    if (variable_global_exists("caravanStashDataList1"))
        global.caravanStashDataList1 = -4;
    
    if (variable_global_exists("caravanStashDataList2"))
        global.caravanStashDataList2 = -4;
    
    if (variable_global_exists("caravanStashDataList3"))
        global.caravanStashDataList3 = -4;
    
    if (variable_global_exists("caravanStashDataList4"))
        global.caravanStashDataList4 = -4;
    
    if (variable_global_exists("scrollsDataList"))
        global.scrollsDataList = -4;
    
    if (variable_global_exists("globalmapDataMap"))
        global.globalmapDataMap = -4;
    
    if (variable_global_exists("globalmapLocationsDataMap"))
        global.globalmapLocationsDataMap = -4;
    
    if (variable_global_exists("globalmapMountainsList"))
        global.globalmapMountainsList = -4;
    
    if (variable_global_exists("globalmapUserMarksList"))
        global.globalmapUserMarksList = -4;
    
    if (variable_global_exists("globalmapRandomSequenceList"))
        global.globalmapRandomSequenceList = -4;
    
    if (variable_global_exists("fractionsDataMap"))
        global.fractionsDataMap = -4;
    
    if (variable_global_exists("caravanDataMap"))
        global.caravanDataMap = -4;
    
    if (variable_global_exists("caravanUpgradesList"))
        global.caravanUpgradesList = -4;
    
    if (variable_global_exists("caravanFollowersList"))
        global.caravanFollowersList = -4;
    
    if (variable_global_exists("caravanEventsMap"))
        global.caravanEventsMap = -4;
    
    if (variable_global_exists("caravanRoomMap"))
        global.caravanRoomMap = -4;
    
    if (variable_global_exists("caravanSkinsMap"))
        caravanSkinsMap = -4;
    
    if (variable_global_exists("caravan_events_triggered"))
        global.caravan_events_triggered = -4;
    
    if (variable_global_exists("caravan_scenes_triggered"))
        global.caravan_scenes_triggered = -4;
    
    if (variable_global_exists("caravan_event_active"))
        global.caravan_event_active = -4;
    
    if (variable_global_exists("caravan_event_postponed"))
        global.caravan_event_postponed = -4;
    
    if (variable_global_exists("dungeonRoomsDropNumberMap"))
        global.dungeonRoomsDropNumberMap = -4;
    
    if (variable_global_exists("dungeonRoomsDropNamesMap"))
        global.dungeonRoomsDropNamesMap = -4;
    
    if (variable_global_exists("dungeonSaveGraphMap"))
        global.dungeonSaveGraphMap = -4;
}
