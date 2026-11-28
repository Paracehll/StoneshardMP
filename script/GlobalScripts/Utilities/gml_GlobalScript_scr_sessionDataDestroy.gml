function scr_sessionDataDestroy()
{
    global.onPlayerEffectsList = __dsDebuggerListDestroy(global.onPlayerEffectsList);
    global.player_animations_list = __dsDebuggerListDestroy(global.player_animations_list);
    global.locationRoomEntityStringList = __dsDebuggerListDestroy(global.locationRoomEntityStringList);
    global.locationRoomEntityHashList = __dsDebuggerListDestroy(global.locationRoomEntityHashList);
    
    if (!(0 || global.playerGridX == -4))
    {
        global.caravan_events = __dsDebuggerListDestroy(global.caravan_events);
        global.caravan_scenes = __dsDebuggerListDestroy(global.caravan_scenes);
        global.caravan_events_database = __dsDebuggerMapDestroy(global.caravan_events_database);
    }
    
    global.steam_richpresence_session_ready = false;
    global.floor_counter = 0;
    instance_destroy(o_player_observer);
    instance_destroy(o_enemyTransitionsController);
    instance_destroy(o_atlasRenderController);
    instance_destroy(o_unitsRenderController);
}
