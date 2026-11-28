if (contractsGenerate)
{
    with (o_time_controller)
    {
        for (var i = 0; i < ds_list_size(contract_list); i++)
        {
            var contract = ds_list_find_value(contract_list, i);
            
            if (ds_map_find_value(contract, "isGenerate"))
            {
                ds_map_replace(contract, "Refresh", 0);
                scr_contract_delete(contract, false);
            }
        }
        
        var _listSize = ds_list_size(global.dungeons);
        
        for (var _i = 0; _i < _listSize; _i += 2)
        {
            var xx = ds_list_find_value(global.dungeons, _i);
            var yy = ds_list_find_value(global.dungeons, _i + 1);
            scr_dungeon_reset_preprocess(xx, yy);
            scr_globaltile_dungeon_set("dungeon_is_open", true, xx, yy);
            scr_globaltile_dungeon_set("boss_alive", true, xx, yy);
            scr_globaltile_dungeon_set("dungeon_reset", 0, xx, yy);
        }
        
        event_user(1);
        
        for (var _i = 1; _i <= 23; _i++)
            scr_console_contract([_i]);
    }
    
    __show_debug_message("[ROOM STRESS-TESTER] CONTRACTS GENERATED");
}

for (var _i = startGridX; _i <= endGridX; _i++)
{
    for (var _j = startGridY; _j <= endGridY; _j++)
    {
        var _room = scr_globaltile_get_room(_i, _j);
        var _dungeonExists = scr_globaltile_dungeon_exists(_i, _j) && !scr_globaltile_dungeon_get("is_quest_dungeon", _i, _j, false);
        
        if (_room != -1 && (!dungeonOnly || (dungeonOnly && _dungeonExists)))
        {
            ds_list_add(roomsList, _room, _i, _j, 0);
            
            if (_dungeonExists)
            {
                var _floors = scr_globaltile_dungeon_get("dungeon_amountFloors", _i, _j);
                
                for (_f = 1; _f <= _floors; _f++)
                    ds_list_add(roomsList, 188, _i, _j, _f);
                
                var _f = _floors - 1;
                
                while (_f >= 1)
                {
                    ds_list_add(roomsList, 188, _i, _j, _f);
                    _f--;
                }
                
                ds_list_add(roomsList, _room, _i, _j, 0);
            }
        }
    }
    
    startGridY = global.glmapStartY;
}

roomsListSize = ds_list_size(roomsList);
__show_debug_message("[ROOM STRESS-TESTER] TEST STARTED");
