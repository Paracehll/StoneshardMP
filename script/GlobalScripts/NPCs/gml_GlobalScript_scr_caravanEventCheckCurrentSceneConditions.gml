function scr_caravanEventCheckCurrentSceneConditions()
{
    if (!scr_caravanEventExists())
        return false;
    
    if (scr_caravanEventDataGet("duration") != -4)
        return true;
    
    var _event_id = scr_caravanEventDataGet("id");
    
    if (!is_string(_event_id))
        return false;
    
    var _event_data = ds_map_find_value(global.caravan_events_database, _event_id);
    
    if (scr_caravanEventEvaluateTriggerCondition(_event_id) && scr_caravanFollowerExists(ds_map_find_value(_event_data, "follower")))
        return true;
    
    var _payload = ds_map_find_value(global.caravan_event_active, "payload");
    
    if (!(is_numeric(_payload) && ds_exists(_payload, ds_type_map) && ds_map_find_value(_payload, "disable_validation")))
        scr_caravanEventDelete(true);
    
    return false;
}

function scr_caravanEventCheckItemDropTriggerConditions(arg0)
{
    var _event_id = scr_caravanEventDataGet("id");
    
    if (!is_string(_event_id))
        exit;
    
    var _event_data = ds_map_find_value(global.caravan_events_database, _event_id);
    
    if (__is_undefined(_event_data) || !is_array(ds_map_find_value(_event_data, "trigger_array")))
        exit;
    
    var _trigger_type = array_try_get(ds_map_find_value(_event_data, "trigger_array"), 0);
    var _trigger_value = array_try_get(ds_map_find_value(_event_data, "trigger_array"), 1);
    
    if (_trigger_type == "inventory_item" && !__is_undefined(_trigger_value))
    {
        if (is_numeric(_trigger_value))
        {
            assert(object_exists(_trigger_value));
            _trigger_value = [_trigger_value];
        }
        
        if (scr_array_contains(_trigger_value, arg0.object_index))
            scr_caravanEventCheckCurrentSceneConditions();
    }
}
