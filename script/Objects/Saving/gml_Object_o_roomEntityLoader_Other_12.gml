var _timer = get_timer();
event_inherited();
staticEntitiesInstancesMap = __dsDebuggerMapDestroy(staticEntitiesInstancesMap);
entitiesDataMap = __dsDebuggerMapDestroy(entitiesDataMap);
scr_locationRoomPresetFlagsReset(locationTag, roomTag, presetTag);
__show_debug_message("[ROOM ENTITY LOADER] " + locationTag + " | " + string(roomTag) + " | " + string(presetTag) + " - Load End time elapsed: " + string(get_timer() - _timer));
