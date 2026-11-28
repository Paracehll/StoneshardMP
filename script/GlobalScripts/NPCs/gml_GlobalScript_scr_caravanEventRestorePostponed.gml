function scr_caravanEventPostponeCurrent()
{
    if (ds_map_empty(global.caravan_event_active))
        exit;
    
    global.caravan_event_postponed = ds_map_change_map(global.caravanDataMap, "caravan_event_postponed", ds_map_clone(global.caravan_event_active));
    __dsDebuggerMapClear(global.caravan_event_active);
}

function scr_caravanEventRestorePostponed()
{
    if (0 || global.playerGridX == -4)
        return false;
    
    if (ds_map_empty(global.caravan_event_postponed))
        return false;
    
    var _postponed_event_id = ds_map_find_value(global.caravan_event_postponed, "id");
    var _event_data = ds_map_find_value(global.caravan_events_database, _postponed_event_id);
    
    if (!__is_undefined(_event_data))
    {
        var _follower_key = ds_map_find_value(_event_data, "follower");
        
        if (is_string(_follower_key) && !scr_caravanEventCheckFollowerConditions(_follower_key, _postponed_event_id))
            return false;
    }
    
    global.caravan_event_active = ds_map_change_map(global.caravanDataMap, "caravan_event_active", ds_map_clone(global.caravan_event_postponed));
    __dsDebuggerMapClear(global.caravan_event_postponed);
    
    if (ds_map_exists(global.caravan_event_active, "is_swapped"))
    {
        print_i("Swapped postponed active event", scr_caravanEventDataGet("id"), "back");
        ds_map_delete(global.caravan_event_active, "is_swapped");
    }
    
    return true;
}

function scr_caravanEventPostponedSwapForth()
{
    if (scr_caravanEventExists() && scr_caravanEventPostponedExists())
    {
        var _active_event = ds_map_clone(global.caravan_event_active);
        var _postponed_event = ds_map_clone(global.caravan_event_postponed);
        global.caravan_event_active = ds_map_change_map(global.caravanDataMap, "caravan_event_active", _postponed_event);
        global.caravan_event_postponed = ds_map_change_map(global.caravanDataMap, "caravan_event_postponed", _active_event);
        ds_map_set(global.caravan_event_active, "is_swapped", true);
    }
    else
    {
    }
}

function scr_caravanEventPostponedSwapBack()
{
    if (scr_caravanEventExists() && scr_caravanEventPostponedExists())
    {
        if (!ds_map_exists(global.caravan_event_active, "is_swapped"))
            exit;
        else
            ds_map_delete(global.caravan_event_active, "is_swapped");
        
        var _active_event = ds_map_clone(global.caravan_event_active);
        var _postponed_event = ds_map_clone(global.caravan_event_postponed);
        global.caravan_event_active = ds_map_change_map(global.caravanDataMap, "caravan_event_active", _postponed_event);
        global.caravan_event_postponed = ds_map_change_map(global.caravanDataMap, "caravan_event_postponed", _active_event);
    }
    else
    {
    }
}
