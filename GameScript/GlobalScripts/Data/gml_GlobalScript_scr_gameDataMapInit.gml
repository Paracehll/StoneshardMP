function scr_gameDataMapInit()
{
    if (global.is_load_game)
    {
        global.gameDataMap = ds_map_find_value(global.saveDataMap, "gameDataMap");
        global.seed = ds_map_find_value(global.gameDataMap, "seed");
        global.permadeathMode = ds_map_find_value(global.gameDataMap, "permadeath");
        
        if (0 || global.playerGridX == -4)
        {
            global.dungeonSeed = ds_map_find_value(global.gameDataMap, "dungeonSeed");
            global.dungeonRoomsDropNumberMap = ds_map_find_value(global.gameDataMap, "roomsDropMap");
            global.dungeonSaveGraphMap = ds_map_find_value(global.gameDataMap, "saveGraphMap");
            global.dungeonRoomsDropNamesMap = ds_map_find_value(global.gameDataMap, "roomsDropCurrentMap");
            global.generatorVersionPrologue = ds_map_find_value(global.gameDataMap, "currentDungeonVersion");
            
            if (__is_undefined(global.dungeonRoomsDropNumberMap))
            {
                global.dungeonRoomsDropNumberMap = __dsDebuggerMapCreate();
                ds_map_add_map(global.gameDataMap, "roomsDropMap", global.dungeonRoomsDropNumberMap);
            }
            
            if (__is_undefined(global.dungeonSaveGraphMap))
            {
                global.dungeonSaveGraphMap = __dsDebuggerMapCreate();
                ds_map_add_map(global.gameDataMap, "saveGraphMap", global.dungeonSaveGraphMap);
            }
            
            if (__is_undefined(global.dungeonRoomsDropNamesMap))
            {
                global.dungeonRoomsDropNamesMap = __dsDebuggerMapCreate();
                ds_map_add_map(global.gameDataMap, "roomsDropCurrentMap", global.dungeonRoomsDropNamesMap);
            }
            
            if (__is_undefined(global.generatorVersionPrologue))
            {
                global.generatorVersionPrologue = "1<1<1<1<1";
                ds_map_set(global.gameDataMap, "currentDungeonVersion", global.generatorVersionPrologue);
            }
        }
    }
    else
    {
        global.gameDataMap = __dsDebuggerMapCreate();
        global.seed = irandom_range(1000000, 8000000);
        ds_map_set(global.gameDataMap, "caveInit", true);
        ds_map_set(global.gameDataMap, "seed", global.seed);
        ds_map_set(global.gameDataMap, "permadeath", global.permadeathMode);
        ds_map_set(global.gameDataMap, "prologue", 0 || global.playerGridX == -4);
        ds_map_set(global.gameDataMap, "wipeVersion", global.slotsWipeVersion);
        ds_map_set(global.gameDataMap, "compiler", global.slotsCompiler);
        ds_map_set(global.gameDataMap, "dateTime", -4);
        
        if (0 || global.playerGridX == -4)
        {
            global.dungeonSeed = "-4<-4<-4<-4";
            global.dungeonRoomsDropNumberMap = __dsDebuggerMapCreate();
            global.dungeonRoomsDropNamesMap = __dsDebuggerMapCreate();
            global.dungeonSaveGraphMap = __dsDebuggerMapCreate();
            global.generatorVersionPrologue = "5<5<5<5<5";
            ds_map_set(global.gameDataMap, "dungeonSeed", global.dungeonSeed);
            ds_map_set(global.gameDataMap, "currentDungeonVersion", global.generatorVersionPrologue);
            ds_map_add_map(global.gameDataMap, "roomsDropMap", global.dungeonRoomsDropNumberMap);
            ds_map_add_map(global.gameDataMap, "saveGraphMap", global.dungeonSaveGraphMap);
            ds_map_add_map(global.gameDataMap, "roomsDropCurrentMap", global.dungeonRoomsDropNamesMap);
        }
        
        ds_map_add_map(global.saveDataMap, "gameDataMap", global.gameDataMap);
    }
}
