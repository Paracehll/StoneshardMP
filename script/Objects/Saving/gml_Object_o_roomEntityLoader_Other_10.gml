var _timer = get_timer();
event_inherited();
staticEntitiesInstancesMap = __dsDebuggerMapCreate();
scr_locationRoomPresetStaticInstancesPrepare(staticEntitiesInstancesMap, presetTag);
entitiesDataMap = scr_locationRoomPresetGetEntitiesMap(locationTag, roomTag, presetTag, true);
__show_debug_message("[ROOM ENTITY LOADER] " + locationTag + " | " + string(roomTag) + " | " + string(presetTag) + " - Load Start time elapsed: " + string(get_timer() - _timer));
