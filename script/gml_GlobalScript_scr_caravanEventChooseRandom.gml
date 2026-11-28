function scr_caravanEventChooseRandom()
{
    var _caravan_event_timestamp = ds_map_find_value_ext(global.caravanEventsMap, "caravan_events_timestamp", -1);
    
    if (ds_map_empty(global.caravan_event_active) && _caravan_event_timestamp != -1)
    {
        var _daysPassed = scr_timeGetPassed(_caravan_event_timestamp, 3);
        
        if (_daysPassed >= (6 - scr_caravanFollowerNumber()))
        {
            ds_map_set(global.caravanEventsMap, "caravan_events_timestamp", scr_timeGetTimestamp());
            
            if (ds_list_size(global.caravan_events) == 0)
            {
                ds_list_copy(global.caravan_events, global.caravan_events_triggered);
                ds_list_shuffle(global.caravan_events);
                __dsDebuggerListClear(global.caravan_events_triggered);
            }
            
            var _size = ds_list_size(global.caravan_events);
            
            for (var i = 0; i < _size; i++)
            {
                var _event_id = ds_list_find_value(global.caravan_events, i);
                var _event_data = ds_map_find_value(global.caravan_events_database, _event_id);
                var _follower_key = ds_map_find_value(_event_data, "follower");
                var _scene_is_activate = true;
                
                if (scr_caravanEventCheckFollowerConditions(_follower_key, _event_id) && ds_map_find_value(_event_data, "category") == "event")
                {
                    var _follower_index = __asset_get_index(_follower_key);
                    assert(object_exists(_follower_index), "Couldn't find follower object with name {0} for random event {1}", _follower_key, _event_id);
                    
                    with (_follower_index)
                    {
                        if (scr_dialogue_is_first_talk(dialog_id))
                            _scene_is_activate = false;
                    }
                    
                    if (_scene_is_activate)
                    {
                        scr_caravanEventActivate(_event_id);
                        ds_list_delete(global.caravan_events, i);
                        break;
                    }
                }
            }
        }
    }
}
