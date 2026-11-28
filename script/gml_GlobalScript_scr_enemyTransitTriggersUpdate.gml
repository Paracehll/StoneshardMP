function scr_enemyTransitTriggersUpdate()
{
    with (o_enemyTransitionsController)
        event_user(1);
    
    exit;
    
    if (turn_count != o_controller.turns)
    {
        if (!ds_list_empty(global.agred_enemy_list))
        {
            turn_count = o_controller.turns;
            var _execute = false;
            var _pos = -4;
            var _mob = undefined;
            
            for (var i = 0; i < ds_list_size(global.agred_enemy_list); i++)
            {
                var _array = ds_list_find_value(global.agred_enemy_list, i);
                
                if (__is_undefined(_array))
                {
                    ds_list_delete(global.agred_enemy_list, i);
                }
                else
                {
                    _array[1]--;
                    
                    if (_array[1] <= 0)
                    {
                        _pos = i;
                        _mob = _array[0];
                    }
                    
                    ds_list_replace(global.agred_enemy_list, i, _array);
                }
            }
            
            var _transitionSpawnerList = __dsDebuggerListCreate();
            
            with (o_enemyTransitSpawnTrigger)
            {
                if (ds_list_find_index(_transitionSpawnerList, id) < 0)
                {
                    var _xx = x;
                    var _yy = y;
                    
                    if (!scr_pat_prototype(_xx, _yy, 0, 0) && !position_meeting(_xx, _yy, o_unit))
                        ds_list_add(_transitionSpawnerList, id);
                }
            }
            
            ds_list_shuffle(_transitionSpawnerList);
            
            if (!ds_list_empty(_transitionSpawnerList))
            {
                with (ds_list_find_value(_transitionSpawnerList, 0))
                {
                    if (!__is_undefined(_mob))
                    {
                        with (_mob)
                        {
                            scr_locationRoomEntityGenerateType(id, "dynamic");
                            scr_locationRoomEntityGenerateTag(id, "room");
                            scr_locationRoomEntityGeneratePresetTag(id, "default");
                            persistent = false;
                            
                            for (var i = 0; i < ds_list_size(buffs); i++)
                            {
                                if (instance_exists(ds_list_find_value(buffs, i)))
                                {
                                    with (ds_list_find_value(buffs, i))
                                    {
                                        persistent = false;
                                        event_user(13);
                                    }
                                }
                                else
                                {
                                    ds_list_delete(buffs, i);
                                    i--;
                                }
                            }
                            
                            for (var i = 0; i < ds_list_size(onUnitEffectsList); i++)
                            {
                                with (ds_list_find_value(onUnitEffectsList, i))
                                    persistent = false;
                            }
                            
                            for (var i = 0; i < ds_list_size(animations_list); i++)
                            {
                                with (ds_list_find_value(animations_list, i))
                                    persistent = false;
                            }
                            
                            for (var i = 0; i < ds_list_size(consum_list); i++)
                            {
                                with (ds_list_find_value(consum_list, i))
                                    persistent = false;
                            }
                            
                            for (var i = 0; i < ds_list_size(pass_skill); i++)
                            {
                                with (ds_list_find_value(pass_skill, i))
                                    persistent = false;
                            }
                            
                            ai_is_on = true;
                            
                            if (ds_list_find_index(o_player.enemylist, id) < 0)
                                ds_list_add(o_player.enemylist, id);
                            
                            ds_list_delete(global.agred_enemy_list, _pos);
                            xx = clamp(other.x, 0, room_width);
                            yy = clamp(other.y, 0, room_height);
                            x = xx;
                            y = yy;
                            draw_x = x;
                            draw_y = y;
                            event_user(5);
                            visible = is_visible(id);
                            ds_grid_set(o_controller.posgrid, x div 26, y div 26, id);
                        }
                    }
                }
            }
            
            _transitionSpawnerList = __dsDebuggerListDestroy(_transitionSpawnerList);
        }
    }
}
