var _timer = get_timer();
event_inherited();
entitiesDataMap = __dsDebuggerMapCreate();
__show_debug_message("[ROOM ENTITY SAVER] " + locationTag + " | " + string(roomTag) + " | " + string(presetTag) + " - Save Start time elapsed: " + string(get_timer() - _timer));
