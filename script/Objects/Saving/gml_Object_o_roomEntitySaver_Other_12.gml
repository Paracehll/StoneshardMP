var _timer = get_timer();
event_inherited();
scr_locationRoomPresetSetEntitiesMap(locationTag, roomTag, presetTag, entitiesDataMap);
entitiesDataMap = __dsDebuggerMapDestroy(entitiesDataMap);
__show_debug_message("[ROOM ENTITY SAVER] " + locationTag + " | " + string(roomTag) + " | " + string(presetTag) + " - Save End time elapsed: " + string(get_timer() - _timer));
