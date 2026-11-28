function scr_caravanEventChooseDependent()
{
    var _follower_quest_list = ["GatheringFollowersMaster", "GatheringFollowersHuntress", "GatheringFollowersQuartermaster"];
    var _follower_event_list = ["darrel_hired", "alda_hired", "leif_hired"];
    var i = array_length(_follower_quest_list) - 1;
    
    while (i >= 0)
    {
        if (!scr_quest_get_complete(_follower_quest_list[i]))
        {
            var _event_id = _follower_event_list[i];
            var _caravan_scene_index = ds_list_find_index(global.caravan_scenes, _event_id);
            
            if (_caravan_scene_index == -1)
            {
                var _activated_scene_index = ds_list_find_index(global.caravan_scenes_triggered, _event_id);
                
                if (_activated_scene_index >= 0)
                    ds_list_delete(global.caravan_scenes_triggered, _activated_scene_index);
                
                ds_list_add(global.caravan_scenes, _event_id);
            }
        }
        
        i--;
    }
    
    var _size = ds_list_size(global.caravan_scenes);
    var _scene_array = array_create(_size, undefined);
    print_i("Choosing caravan event...");
    i = _size - 1;
    
    while (i >= 0)
    {
        _scene_array[i] = ds_list_find_value(global.caravan_scenes, i);
        i--;
    }
    
    _scene_array = array_shuffle(_scene_array);
    array_sort(_scene_array, function(arg0, arg1)
    {
        var _data1 = ds_map_find_value(global.caravan_events_database, arg0);
        var _data2 = ds_map_find_value(global.caravan_events_database, arg1);
        
        if (__is_undefined(_data1) || __is_undefined(_data2))
            return sign(__is_undefined(_data2) - __is_undefined(_data1));
        
        var _x = ds_map_find_value(_data1, "priority") ?? 0;
        var _y = ds_map_find_value(_data2, "priority") ?? 0;
        return sign(_x - _y);
    });
    var _activate_scene_id = undefined;
    var _activate_scene_data = undefined;
    var _activate_scene_priority = 0;
    var _has_active_event = false;
    var _payload = __dsDebuggerMapCreate();
    
    if (scr_caravanEventExists())
        _has_active_event = scr_caravanEventCheckCurrentSceneConditions();
    
    var _event_data, _scene_id;
    
    for (var _index = 0; _index < _size; _index++)
    {
        _scene_id = _scene_array[_index];
        _event_data = ds_map_find_value(global.caravan_events_database, _scene_id);
        
        if (__is_undefined(_event_data) || ds_list_find_index(global.caravan_scenes_triggered, _scene_id) != -1)
            continue;
        
        var _event_priority = ds_map_find_value(_event_data, "priority");
        
        if (_has_active_event)
        {
            var _active_event_id = scr_caravanEventDataGet("id");
            var _active_event_data = ds_map_find_value(global.caravan_events_database, _active_event_id);
            
            if (!(_event_priority == -9999 && (__is_undefined(_active_event_data) || ds_map_find_value(_active_event_data, "priority") > _event_priority)))
                continue;
        }
        
        if (scr_caravanEventCheckFollowerConditions(ds_map_find_value(_event_data, "follower"), _scene_id) && scr_caravanEventEvaluateTriggerCondition(_scene_id, _payload))
        {
            _activate_scene_id = _scene_id;
            _activate_scene_data = _event_data;
            _activate_scene_priority = _event_priority;
            
            if (_has_active_event)
            {
                scr_caravanEventPostponeCurrent();
                scr_caravanEventDelete(true);
            }
            
            break;
        }
    }
    
    if (ds_map_empty(_payload))
        _payload = __dsDebuggerMapDestroy(_payload);
    
    if (is_string(_activate_scene_id))
    {
        var _follower_key = string(ds_map_find_value(_event_data, "follower"));
        var _follower_index = __asset_get_index(_follower_key);
        assert(object_exists(_follower_index));
        var _npc_target = ds_map_find_value(_event_data, "npc_target");
        
        if (is_numeric(_npc_target) && object_exists(_npc_target) && !instance_exists(_npc_target))
        {
            if (ds_map_find_value(_event_data, "priority") > -10)
            {
                if (_payload)
                    _payload = __dsDebuggerMapDestroy(_payload);
                
                return false;
            }
        }
        
        with (_follower_index)
        {
            if (scr_dialogue_is_first_talk(dialog_id) && _activate_scene_priority > -10)
            {
                if (_payload)
                    _payload = __dsDebuggerMapDestroy(_payload);
                
                return false;
            }
        }
        
        scr_caravanEventActivate(_scene_id, _payload);
        scr_caravanEventRemoveSceneFromEventList(_scene_id);
        return true;
    }
    else
    {
        _payload = __dsDebuggerMapDestroy(_payload);
    }
    
    return false;
}
