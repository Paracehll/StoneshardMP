function scr_caravanEventActivate(arg0, arg1)
{
    var _event = ds_map_find_value(global.caravan_events_database, arg0);
    
    if (__is_undefined(_event))
    {
        print_w("Uknown caravan event `" + string(arg0) + "`");
        return false;
    }
    
    ds_map_add(global.caravan_event_active, "id", arg0);
    ds_map_add(global.caravan_event_active, "timestamp", scr_timeGetTimestamp());
    ds_map_add(global.caravan_event_active, "dialogue_disabled", false);
    
    if (is_numeric(arg1) && ds_exists(arg1, ds_type_map))
        ds_map_add_map(global.caravan_event_active, "payload", arg1);
    else
        ds_map_add(global.caravan_event_active, "payload", -4);
    
    scr_caravanEventIncrementTimesTriggered(arg0);
    scr_dialogue_check_uncomplete_all(arg0);
    return true;
}
