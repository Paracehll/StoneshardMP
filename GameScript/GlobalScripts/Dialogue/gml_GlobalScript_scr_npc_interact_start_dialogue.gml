function scr_npc_interact_start_dialogue()
{
    with (id)
    {
        if (!scr_caravanEventExists() || !(instance_is(self, 831) || instance_is(self, 7072)))
            break;
        
        var _active_event_id = scr_caravanEventDataGet("id");
        var _dialogue_disabled = ds_map_find_value(global.caravan_event_active, "dialogue_disabled");
        
        if (scr_caravanEventIsActiveActor(id))
        {
            if (_dialogue_disabled)
                break;
            
            return scr_dialogue_start(_active_event_id);
        }
        
        if (scr_caravanEventPostponedExists())
        {
            var _postponed_event_id = ds_map_find_value(global.caravan_event_postponed, "id");
            var _postponed_event_data = ds_map_find_value(global.caravan_events_database, _postponed_event_id);
            var _npc_name = object_get_name(object_index);
            
            if (!__is_undefined(_postponed_event_data) && ds_map_find_value(_postponed_event_data, "follower") == _npc_name)
            {
                var _active_event_additional_actor = scr_caravanEventGetAdditionalActor(_active_event_id);
                var _postponed_event_additional_actor = scr_caravanEventGetAdditionalActor(_postponed_event_id);
                
                if (is_array(_active_event_additional_actor) && is_array(_postponed_event_additional_actor))
                {
                    if (instance_is(_active_event_additional_actor[1], _postponed_event_additional_actor[1]))
                    {
                        print("Unable to restore event", _postponed_event_id, "as its extra actor is already used in existing scene");
                        break;
                    }
                }
                
                if (scr_caravanEventHasAdditionalActor(_postponed_event_id))
                    break;
                
                scr_caravanEventPostponedSwapForth();
                
                if (!_dialogue_disabled)
                    return scr_dialogue_start(scr_caravanEventDataGet("id"));
            }
        }
    }
    
    return scr_dialogue_start();
}
