function scr_caravanEventInit(arg0, arg1, arg2, arg3 = -4, arg4 = -4, arg5 = 0, arg6 = true)
{
    var _event = __dsDebuggerMapCreate();
    var _follower_parts = string_split(arg0, "_", true, 127);
    var _follower = "o_npc_" + _follower_parts[0] + "_caravan";
    ds_map_set(_event, "id", arg0);
    ds_map_set(_event, "duration", arg1);
    ds_map_set(_event, "follower", _follower);
    ds_map_set(_event, "npc_target", arg4);
    ds_map_set(_event, "category", arg2);
    ds_map_set(_event, "priority", arg5);
    ds_map_set(_event, "enable_event_speech", arg6);
    
    if (arg3 != -4)
        ds_map_set(_event, "trigger_array", arg3);
    
    ds_map_add_map(global.caravan_events_database, arg0, _event);
    
    if (arg2 == "event")
    {
        if (ds_list_find_index(global.caravan_events, arg0) == -1 && ds_list_find_index(global.caravan_events_triggered, arg0) == -1)
            ds_list_add(global.caravan_events, arg0);
    }
    else if (ds_list_find_index(global.caravan_scenes, arg0) == -1 && ds_list_find_index(global.caravan_scenes_triggered, arg0) == -1)
    {
        ds_list_add(global.caravan_scenes, arg0);
    }
}
