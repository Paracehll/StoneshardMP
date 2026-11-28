var _dungeon_list_size = ds_list_size(global.dungeons);
var _village_progress_list = __dsDebuggerListCreate();

for (var i = 0; i < _dungeon_list_size; i += 2)
{
    var _xx = ds_list_find_value(global.dungeons, i);
    var _yy = ds_list_find_value(global.dungeons, i + 1);
    var _dungeon = scr_globaltile_get("dungeon", _xx, _yy);
    
    if (!_dungeon)
    {
        show_message_async(string(_xx) + "  " + string(_yy));
    }
    else if (scr_globaltile_dungeon_get("is_quest_dungeon", _xx, _yy))
    {
    }
    else
    {
        var _dungeon_contract = ds_map_find_value(_dungeon, "contract_map");
        
        if (!__is_undefined(_dungeon_contract) && _dungeon_contract != -4)
        {
            var _contract_map = scr_contract_get_map(_dungeon_contract);
            
            if (!__is_undefined(_contract_map))
            {
                if (global.playerGridX != _xx || global.playerGridY != _yy)
                {
                    if (!ds_map_find_value(_contract_map, "isTaken"))
                    {
                        if (scr_globaltile_dungeon_get("has_contract", _xx, _yy))
                        {
                            var _contract_expiration = ds_map_find_value(_contract_map, "Contract_Expiration") - 1;
                            ds_map_replace(_contract_map, "Contract_Expiration", _contract_expiration);
                            
                            if (_contract_expiration <= 0)
                            {
                                scr_contract_delete(_contract_map, false, true, false, true, false, true);
                            }
                            else
                            {
                                var _owner_village = scr_glmap_getOwnerLocation(_xx, _yy);
                                
                                if (ds_list_find_index(_village_progress_list, _owner_village) < 0)
                                {
                                    if (scr_globaltile_get("Contract_Current_Count", _owner_village.x, _owner_village.y, 0) > 1)
                                    {
                                        ds_list_add(_village_progress_list, _owner_village);
                                        var _contract_progress = ds_map_find_value_ext(_contract_map, "Contract_Progress", 0);
                                        _contract_progress += irandom_range(7, 10);
                                        ds_map_replace(_contract_map, "Contract_Progress", _contract_progress);
                                        
                                        if (_contract_progress >= 100)
                                        {
                                            ds_map_replace(_contract_map, "Contract_Progress", 0);
                                            scr_contract_delete(_contract_map, false, true, false, false, true, true);
                                        }
                                    }
                                }
                            }
                        }
                        
                        if (!scr_globaltile_dungeon_get("IsSpecial", _xx, _yy) && !scr_globaltile_dungeon_get("has_contract", _xx, _yy) && scr_globaltile_dungeon_get("dungeon_is_open", _xx, _yy))
                        {
                            scr_globaltile_dungeon_set("dungeon_is_open", false, _xx, _yy);
                            scr_dungeon_reset_time(_xx, _yy);
                            continue;
                        }
                    }
                }
            }
        }
        
        var _reset_time = scr_globaltile_dungeon_get("dungeon_reset", _xx, _yy);
        
        if (_reset_time != -4)
        {
            if (_reset_time > 0)
            {
                scr_globaltile_dungeon_set("dungeon_reset", _reset_time - 1, _xx, _yy);
            }
            else if (_reset_time <= 0 && (global.playerGridX != _xx || global.playerGridY != _yy))
            {
                if (!scr_globaltile_dungeon_get("dungeon_is_open", _xx, _yy) || (scr_globaltile_dungeon_get("dungeon_type", _xx, _yy) == "Cave" && scr_globaltile_dungeon_get("dungeon_is_reseting", _xx, _yy)))
                    scr_dungeon_reset_with_contract(_xx, _yy);
            }
        }
    }
}

_village_progress_list = __dsDebuggerListDestroy(_village_progress_list);
