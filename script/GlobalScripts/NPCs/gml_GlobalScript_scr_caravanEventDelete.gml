function scr_caravanEventDelete(arg0 = false, arg1 = true)
{
    if (!scr_caravanEventExists())
        exit;
    
    scr_caravanEventDisableDialogue();
    var _event_id = scr_caravanEventDataGet("id");
    var _event_type = scr_caravanEventDataGet("category");
    
    if (arg0)
    {
        if (_event_type == "scene")
        {
            var _index = ds_list_find_index(global.caravan_scenes_triggered, _event_id);
            
            if (_index != -1)
            {
                ds_list_delete(global.caravan_scenes_triggered, _index);
                ds_list_add(global.caravan_scenes, _event_id);
            }
        }
    }
    else if (_event_type == "scene")
    {
        scr_caravanEventRemoveSceneFromEventList(_event_id);
    }
    else
    {
        ds_list_add(global.caravan_events_triggered, _event_id);
    }
    
    scr_characterStatsUpdateAdd("happenedEvents", 1);
    
    if (arg1 && scr_caravanEventPostponedExists())
    {
        if (scr_caravanEventHasAdditionalActor(ds_map_find_value(global.caravan_event_postponed, "id")))
        {
            exit;
        }
        else if (scr_caravanEventRestorePostponed())
        {
            with (o_npc_caravan_event_controller)
                event_user(0);
        }
        else if (ds_map_find_value(global.caravan_event_active, "is_swapped"))
        {
            scr_caravanEventPostponedSwapBack();
            __dsDebuggerMapClear(global.caravan_event_postponed);
        }
        
        exit;
    }
    
    __dsDebuggerMapClear(global.caravan_event_active);
}
