var _timer = get_timer();
event_inherited();

for (var _i = 0; _i < entitiesKeysEventsArrayLength; _i += 2)
{
    var _entityKey = entitiesKeysEventsArray[_i];
    var _entityEvent = entitiesKeysEventsArray[_i + 1];
    var _entityDataMap = ds_map_find_value_ext(entitiesDataMap, _entityKey, -1);
    
    if (_entityDataMap != -1)
    {
        entityStaticInstancesMap = ds_map_find_value(staticEntitiesInstancesMap, _entityKey);
        entityStaticDataMap = ds_map_find_value(_entityDataMap, "static");
        entityDynamicDataMap = ds_map_find_value(_entityDataMap, "dynamic");
        event_user(_entityEvent);
        entityStaticInstancesMap = -1;
        entityStaticDataMap = -1;
        entityDynamicDataMap = -1;
    }
}

__show_debug_message("[ROOM ENTITY LOADER] " + locationTag + " | " + string(roomTag) + " | " + string(presetTag) + " - Load time elapsed: " + string(get_timer() - _timer));
