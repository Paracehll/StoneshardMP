var _timer = get_timer();

for (var _i = 0; _i < entitiesKeysEventsArrayLength; _i += 2)
{
    var _entityKey = entitiesKeysEventsArray[_i];
    var _entityEvent = entitiesKeysEventsArray[_i + 1];
    var _entityDataMap = __dsDebuggerMapCreate();
    ds_map_add_map(_entityDataMap, "static", __dsDebuggerMapCreate());
    ds_map_add_map(_entityDataMap, "dynamic", __dsDebuggerMapCreate());
    ds_map_add_map(entitiesDataMap, _entityKey, _entityDataMap);
    entityStaticDataMap = ds_map_find_value(_entityDataMap, "static");
    entityDynamicDataMap = ds_map_find_value(_entityDataMap, "dynamic");
    event_user(_entityEvent);
    entityStaticDataMap = -1;
    entityDynamicDataMap = -1;
}

__show_debug_message("[ROOM ENTITY SAVER] " + locationTag + " | " + string(roomTag) + " | " + string(presetTag) + " - Save time elapsed: " + string(get_timer() - _timer));
