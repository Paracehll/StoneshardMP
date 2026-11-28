function scr_caravanEventEvaluateTriggerCondition(arg0, arg1 = -4)
{
    var _event_data = ds_map_find_value(global.caravan_events_database, arg0);
    
    if (!(is_numeric(_event_data) && ds_exists(_event_data, ds_type_map)))
        return false;
    
    var _follower_key = ds_map_find_value(_event_data, "follower");
    var _follower_index = __asset_get_index(_follower_key);
    var _trigger_array = ds_map_find_value(_event_data, "trigger_array");
    
    if (!is_array(_trigger_array))
        return false;
    
    if (array_length(_trigger_array) == 0)
        return true;
    
    var _trigger_type = _trigger_array[0];
    var _trigger_value = _trigger_array[1];
    var _payload_present = is_numeric(arg1) && arg1;
    var _evaluation_result = false;
    
    switch (_trigger_type)
    {
        case "loyalty":
            return scr_caravanFollowerLoyaltyGet(_follower_key) >= _trigger_value;
        
        case "caravan_time":
            return scr_caravanFollowerSpendingTimeGet(_follower_key) >= _trigger_value;
        
        case "quest_stage_check":
            return scr_quest_get_progress(_trigger_value, _trigger_array[2]) == _trigger_array[3];
        
        case "afterfight":
            with (_follower_index)
            {
                if (scr_npc_get_global_info("afterfight"))
                    return true;
            }
            
            return false;
        
        case "location":
            var _location = scr_glmap_getLocation(_trigger_value);
            var _test_distance = array_try_get(_trigger_array, 2);
            var _check_visited = array_try_get(_trigger_array, 3);
            var _distance = scr_caravanPositionGetDistance(_location.x, _location.y);
            
            if (_test_distance == undefined)
                _test_distance = 2;
            
            if (_check_visited != undefined && _check_visited)
            {
                if (!scr_globaltile_get("isOpen", _location.x, _location.y))
                    return false;
            }
            
            if (_trigger_value == "FuneralCave" && _follower_key == "o_npc_alda_caravan")
            {
                if (!(scr_quest_get_complete("questManticore") || scr_quest_get_progress("questManticore", "questManticore_KillManticore") >= 0))
                {
                    print_w(arg0, "unable to activate - quest conditions aren't met!");
                    return false;
                }
            }
            
            return _distance <= _test_distance;
        
        case "rurmor_tile_class":
            var _list = [];
            var i = array_length(_trigger_value) - 1;
            
            while (i >= 0)
            {
                _list = array_concat(_list, scr_glmap_getLocationByClass(_trigger_value[i]));
                i--;
            }
            
            var _px = global.playerGridX;
            var _py = global.playerGridY;
            var _count = array_length(_list);
            var _distance_max = 4;
            var _result = undefined;
            i = _count - 1;
            
            while (i >= 0)
            {
                var _point = _list[i];
                _distance = point_distance(_px, _py, _point.x, _point.y);
                
                if (_distance <= _distance_max)
                {
                    _distance_max = _distance;
                    _result = _point;
                }
                
                i--;
            }
            
            if (is_struct(_result))
            {
                if (_payload_present)
                {
                    ds_map_set(arg1, "POIClass", _result.class);
                    ds_map_set(arg1, "LocationX", _result.x);
                    ds_map_set(arg1, "LocationY", _result.y);
                }
                
                return true;
            }
            
            return false;
        
        case "inventory_item":
            if (is_array(_trigger_value))
            {
                _count = array_length(_trigger_value);
                
                for (i = 0; i < _count; i++)
                {
                    if (scr_instance_exists_item(_trigger_value[i]))
                        return true;
                }
            }
            else if (is_numeric(_trigger_value) && scr_instance_exists_item(_trigger_value))
            {
                return true;
            }
            
            return false;
        
        case "quest_completion":
            if (scr_quest_get_complete(_trigger_value))
            {
                var _completed_at = scr_quest_get_completed_at(_trigger_value);
                var _follower_added_at = scr_caravanFollowerGetAddedAt(_follower_key);
                return _completed_at >= _follower_added_at;
            }
            
            return false;
        
        case "dungeon_nearby":
            _distance_max = _trigger_value;
            var _min_tier = array_try_get(_trigger_array, 2) ?? 0;
            var _dungeon_class = array_try_get(_trigger_array, 3);
            _list = scr_glmap_getLocationByType("Dungeon");
            _count = array_length(_list);
            _px = global.playerGridX;
            _py = global.playerGridY;
            _result = undefined;
            i = _count - 1;
            
            while (i >= 0)
            {
                var _point = _list[i];
                var _tier = scr_globaltile_dungeon_get("dungeon_tier", _point.x, _point.y);
                
                if (_tier >= _min_tier)
                {
                    var _class = variable_struct_get(_point, "class");
                    
                    if (_dungeon_class != undefined && _class != _dungeon_class)
                    {
                    }
                    else
                    {
                        _distance = point_distance(_px, _py, _point.x, _point.y);
                        
                        if (_distance < _distance_max)
                        {
                            _distance_max = _distance;
                            _result = _point;
                        }
                    }
                }
                
                i--;
            }
            
            if (is_struct(_result))
            {
                var _dx = _result.x;
                var _dy = _result.y;
                var _name = scr_dungeon_get_processed_name(_dx, _dy);
                var _is_known = false;
                
                if (scr_globaltile_get("isOpen", _dx, _dy) || scr_globalmapRumorExists(_dx, _dy))
                    _is_known = true;
                
                if (_payload_present)
                {
                    ds_map_set(arg1, "DungeonName", _name);
                    ds_map_set(arg1, "IsKnownDungeon", _is_known);
                    
                    if (scr_globalmapFogExists(_dx, _dy))
                    {
                        ds_map_set(arg1, "DungeonX", _dx);
                        ds_map_set(arg1, "DungeonY", _dy);
                    }
                    else
                    {
                        ds_map_set(arg1, "DungeonX", -4);
                        ds_map_set(arg1, "DungeonY", -4);
                    }
                }
                
                return true;
            }
            
            return false;
        
        default:
            print_e("Unknown caravan event trigger type `" + string(_trigger_type) + "`");
    }
    
    return false;
}
