function scr_caravanEventPayloadAdd(arg0, arg1, arg2 = -4)
{
    if (ds_map_empty(global.caravan_event_active))
        exit;
    
    var _payload_map = ds_map_find_value(global.caravan_event_active, "payload");
    
    if (!(is_numeric(_payload_map) && _payload_map))
    {
        _payload_map = __dsDebuggerMapCreate();
        ds_map_delete(global.caravan_event_active, "payload");
        ds_map_add_map(global.caravan_event_active, "payload", _payload_map);
    }
    
    if (ds_map_exists(_payload_map, arg0))
    {
        if (ds_map_is_map(_payload_map, arg0))
            __dsDebuggerMapDestroy(ds_map_find_value(_payload_map, arg0));
        
        if (ds_map_is_list(_payload_map, arg0))
            __dsDebuggerListDestroy(ds_map_find_value(_payload_map, arg0));
        
        ds_map_delete(_payload_map, arg0);
    }
    
    if (arg2 == 1)
    {
        ds_map_add_map(_payload_map, arg0, arg1);
    }
    else if (arg2 == 2)
    {
        ds_map_add_list(_payload_map, arg0, arg1);
    }
    else
    {
        assert(arg2 <= 0);
        ds_map_add(_payload_map, arg0, arg1);
    }
}

function scr_caravanEventPayloadGet(arg0, arg1 = undefined)
{
    if (!ds_map_empty(global.caravan_event_active))
    {
        var _payload_map = ds_map_find_value(global.caravan_event_active, "payload");
        
        if (_payload_map && ds_map_exists(_payload_map, arg0))
            return ds_map_find_value(_payload_map, arg0);
    }
    
    return arg1;
}

function scr_caravanEventPayloadDelete(arg0 = -3)
{
    if (ds_map_empty(global.caravan_event_active))
        exit;
    
    var _payload_map = ds_map_find_value(global.caravan_event_active, "payload");
    
    if (!_payload_map)
        exit;
    
    if (arg0 == -3)
    {
        __dsDebuggerMapDestroy(ds_map_find_value(global.caravan_event_active, "payload"));
        ds_map_delete(global.caravan_event_active, "payload");
        ds_map_add(global.caravan_event_active, "payload", -4);
    }
    else if (ds_map_exists(_payload_map, arg0))
    {
        ds_map_delete(_payload_map, arg0);
    }
}

function scr_caravanEventPayloadExists(arg0 = -1)
{
    return !ds_map_empty(global.caravan_event_active) && is_numeric(ds_map_find_value(global.caravan_event_active, "payload")) && ds_map_find_value(global.caravan_event_active, "payload") != -4 && (arg0 == -1 || ds_map_exists(ds_map_find_value(global.caravan_event_active, "payload"), arg0));
}
