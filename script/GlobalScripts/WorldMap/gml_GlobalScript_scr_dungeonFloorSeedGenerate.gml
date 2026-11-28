function scr_dungeonFloorSeedGenerate()
{
    if (variable_global_exists("__smh_scr_dungeonFloorSeedGenerate"))
    {
        if (global.__smh_scr_dungeonFloorSeedGenerate)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_dungeonFloorSeedGenerate", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _currentFloor = scr_dungeonGetCurrentFloorNumber();
    globalSeed = (0 || global.playerGridX == -4) ? global.dungeonSeed : scr_globaltile_dungeon_get("DungeonSeed");
    floorSeed = irandom(2147483647);
    floorSeedArray = string_split(globalSeed, "<", true, 100);
    var _readIndex = _currentFloor - 1;
    var _globalmapFloorSeed = (_readIndex > (array_length(floorSeedArray) - 1)) ? -4 : real(floorSeedArray[_readIndex]);
    
    if (_globalmapFloorSeed != -4)
        floorSeed = _globalmapFloorSeed;
    
    scr_dungeonWriteSeedInGlobalmap(floorSeed);
    globalSeed = (0 || global.playerGridX == -4) ? global.dungeonSeed : scr_globaltile_dungeon_get("DungeonSeed");
    scr_dungeonFloorSeedSet();
}
