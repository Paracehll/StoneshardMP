function scr_locationRoomPresetStaticInstancesPrepare(arg0, arg1)
{
    var _entitiesKeysArray = ["mobsMap", "npcMap", "corpsesMap", "lootMap", "doorsMap", "transitionsMap", "stuffMap", "containersMap", "marksMap", "triggersMap", "sightsMap", "insectsMap"];
    var _entitiesKeysArrayLength = array_length(_entitiesKeysArray);
    
    for (var _i = 0; _i < _entitiesKeysArrayLength; _i++)
    {
        var _entityKey = _entitiesKeysArray[_i];
        var _entityStaticInstancesMap = __dsDebuggerMapCreate();
        ds_map_add_map(arg0, _entityKey, _entityStaticInstancesMap);
        scr_locationRoomStaticInstancesUpdateIndex(_entityStaticInstancesMap, _entityKey, arg1);
    }
}
