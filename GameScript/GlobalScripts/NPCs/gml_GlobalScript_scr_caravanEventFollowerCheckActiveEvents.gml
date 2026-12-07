function scr_caravanEventFollowerCheckActiveEvents(arg0, arg1)
{
    if (ds_map_find_value(global.caravan_event_active, "dialogue_disabled"))
        exit;
    
    var _event_data = ds_map_find_value(global.caravan_events_database, arg1);
    
    with (arg0)
    {
        if (!is_speech_key_overridable_from_scene)
            continue;
        
        if (__is_undefined(_event_data) || ds_map_find_value(_event_data, "enable_event_speech"))
        {
            animation_speech_key = "scene_generic";
            alarm_speech_count = 100;
        }
    }
    
    var _dialog_id = ds_map_find_value(global.caravan_event_active, "id");
    
    if (is_string(_dialog_id) && scr_dialogue_exists(_dialog_id))
        scr_dialogue_check_uncomplete_all(_dialog_id);
}
