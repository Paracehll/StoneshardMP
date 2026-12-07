if (!(0 || global.playerGridX == -4) && o_controller.is_enemy_transition_location)
{
    var _canCollect = true;
    var _floor = global.locationFloor;
    var _floorNext = global.floor_counter;
    
    if (instance_is_array(transitionID, [7121, 8040]))
    {
        if (_floor == 0 && _floorNext == 1)
        {
            if (scr_globaltile_dungeon_get("dungeon_modification") == "trapgate" && !scr_globaltile_dungeon_get("cageOpend"))
                _canCollect = false;
        }
    }
    
    if (_canCollect)
    {
        if (_floor != 0 && _floorNext == 0)
            _canCollect = false;
        
        var _enemiesList = enemiesList;
        var _playerX = o_player.x;
        var _playerY = o_player.y;
        var _pathGrid = o_controller.newgrid;
        
        with (o_enemy)
        {
            if (ds_list_empty(lock_turn) && HP >= 1 && !isFakeMob)
            {
                var _distance = scr_tile_distance(id, 5376);
                
                if ((_canCollect && !is_o_NPC_ancestor && state == "attack" && _distance < 6) || (is_o_NPC_ancestor && state == "move_to_exit" && _distance < 8))
                {
                    var _turns = 0;
                    
                    if (is_o_NPC_ancestor)
                    {
                        if (scr_npc_get_global_info("floor_counter", -4, -4) == 0)
                            continue;
                        
                        if (global.floor_counter == 0)
                            scr_npc_set_global_info("current_floor", "S1");
                        
                        scr_npc_set_global_info("floor_counter", global.floor_counter);
                        scr_locationRoomEntityGenerateType(id, "dynamic");
                    }
                    
                    scr_mp_clear_tiles(3804);
                    
                    if (path_exists(path))
                    {
                        astar_grid_path(_pathGrid, path, x, y, _playerX, _playerY, 1);
                        _turns = path_get_number(path);
                    }
                    else
                    {
                        _turns = ds_list_size(_enemiesList);
                    }
                    
                    var _map = __dsDebuggerMapCreate();
                    ds_map_add_map(_map, "dataMap", scr_locationRoomEntityMobsSaveDataGet(id));
                    ds_map_add(_map, "turns", _turns);
                    ds_map_add(_map, "turnsInitial", _turns);
                    ds_map_add(_map, "locationTag", scr_locationGenerateTag());
                    ds_map_add(_map, "roomTag", scr_locationRoomGenerateTag());
                    ds_list_add(_enemiesList, _map);
                    ds_list_mark_as_map(_enemiesList, ds_list_size(_enemiesList) - 1);
                    scr_locationRoomEntityGeneratePresetTag(id, "transition");
                }
            }
        }
    }
}
