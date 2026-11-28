function scr_locationRoomPresetBiomeCreate(arg0, arg1, arg2, arg3 = -1)
{
    var _locationTag = scr_locationGenerateTag();
    var _roomTag = scr_locationRoomGenerateTag();
    scr_locationRoomEntityInitDataSet("static", "room", arg2);
    scr_preset_create(arg0, arg1, arg2, global.presets_map_encounter, arg3);
    scr_locationRoomEntityInitDataResetPrevious();
    scr_locationRoomPresetFlagsResetersExecute(arg2);
    scr_locationRoomPresetSpawnersExecute(3970, "dynamic", "room", arg2);
    var _lootInstancesArray = scr_locationRoomEntityLootInstanceGet("N/A", "N/A", arg2);
    var _lootGrowInstancesArray = [];
    var _i = 0;
    
    repeat (array_length(_lootInstancesArray))
    {
        var _lootID = _lootInstancesArray[_i];
        
        if (instance_is(_lootID, 7906))
        {
            scr_locationRoomEntityGenerateTag(_lootID, "biome");
            array_delete(_lootInstancesArray, _i, 1);
            array_push(_lootGrowInstancesArray, _lootID);
        }
        else
        {
            _i++;
        }
    }
    
    var _lootInstancesArrayLength = array_length(_lootInstancesArray);
    var _lootGrowInstancesArrayLength = array_length(_lootGrowInstancesArray);
    
    if (scr_locationRoomPresetFlagGet(_locationTag, _roomTag, arg2, 8, true))
    {
        for (_i = 0; _i < _lootInstancesArrayLength; _i++)
            scr_locationRoomEntityGenerateType(_lootInstancesArray[_i], "dynamic");
        
        scr_locationRoomPresetLootChanceExecute("dynamic", "room", arg2);
    }
    else
    {
        for (_i = 0; _i < _lootInstancesArrayLength; _i++)
            scr_locationRoomEntityLootInstanceDestroy(_lootInstancesArray[_i]);
    }
    
    if (scr_locationRoomPresetFlagGet(_locationTag, _roomTag, arg2, 32, true))
    {
        var _growSpawnModifier = scr_globaltile_get("growSpawnModifier", global.playerGridX, global.playerGridY, 100) / 100;
        
        for (_i = 0; _i < _lootGrowInstancesArrayLength; _i++)
            scr_locationRoomEntityGenerateType(_lootGrowInstancesArray[_i], "dynamic");
        
        scr_locationRoomPresetLootChanceExecute("dynamic", "biome", arg2, 1 / _growSpawnModifier);
    }
    else
    {
        for (_i = 0; _i < _lootGrowInstancesArrayLength; _i++)
            scr_locationRoomEntityLootInstanceDestroy(_lootGrowInstancesArray[_i]);
    }
    
    var _mobsInstancesArray = scr_locationRoomEntityMobsInstanceGet("N/A", "N/A", arg2);
    var _mobsInstancesArrayLength = array_length(_mobsInstancesArray);
    
    if (scr_locationRoomPresetFlagGet(_locationTag, _roomTag, arg2, 1, true))
    {
        for (_i = 0; _i < _mobsInstancesArrayLength; _i++)
            scr_locationRoomEntityGenerateType(_mobsInstancesArray[_i], "dynamic");
        
        scr_locationRoomPresetSpawnersExecute(1332, "dynamic", "room", arg2);
    }
    else
    {
        for (_i = 0; _i < _mobsInstancesArrayLength; _i++)
            scr_locationRoomEntityMobsInstanceDestroy(_mobsInstancesArray[_i]);
        
        scr_locationRoomPresetSpawnersDestroy(1332, arg2);
    }
    
    scr_locationRoomPresetLoaderCreate(_locationTag, _roomTag, arg2);
    scr_locationRoomPresetSaverCreate(_locationTag, _roomTag, arg2);
}
