try
{
    if ((alarm[1] / 2) < 1 && !scr_unitTurnGetTime())
    {
        scr_unitInterractImpact();
        
        if (!is_lock)
        {
            var _can_open = true;
            var _inst1 = scr_tile_get_instance(x, y, 0, 0);
            _can_open = checkCloseBlocker(_inst1);
            
            if (isDoubleDoor)
            {
                var offsetX = 0;
                var offsetY = 0;
                
                if (verticalDoor)
                    offsetX = 26;
                else
                    offsetY = 26;
                
                var _inst2 = scr_tile_get_instance(x + offsetX, y + offsetY, 0, 0);
                _can_open &= checkCloseBlocker(_inst2, offsetX, offsetY);
            }
            
            if (_can_open && (!scr_pat_prototype(x, y, 0, 0) || !is_execute))
            {
                if (!is_execute)
                {
                    scr_actionsLog("openDoor", [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)]);
                    
                    if (!bugsSpawned)
                    {
                        bugsSpawned = true;
                        
                        if (scr_chance_value(50))
                        {
                            var _bugsCount = irandom_range(1, 4);
                            
                            repeat (_bugsCount)
                            {
                                var _bugX = 0;
                                var _bugY = 0;
                                var _direction = 0;
                                
                                if (verticalDoor)
                                {
                                    _bugX = x + irandom_range(0, 26);
                                    _bugY = y + 19 + irandom_range(0, 5);
                                    _direction = 90 + (180 * irandom(1));
                                }
                                else
                                {
                                    _bugX = x + 13 + irandom_range(0, 5);
                                    _bugY = y + irandom_range(0, 26);
                                    _direction = 180 * irandom(1);
                                }
                                
                                with (instance_create_depth(_bugX, _bugY, 0, o_bug))
                                {
                                    lastDirection = _direction;
                                    dir = lastDirection;
                                }
                            }
                        }
                    }
                }
                else if (!is_end)
                {
                    scr_actionsLog("closeDoor", [scr_actionsLogGetName(5376), scr_actionsLogGetName(id)]);
                }
                
                event_user(3);
                scr_allturn();
            }
        }
        else
        {
            var _is_close = true;
            
            if (isQuest)
            {
                var _door_key_array = scr_choose_door_key();
                var _can_open = _door_key_array[0];
                
                if (_can_open)
                {
                    open_skill = 6398;
                    open_consume = _door_key_array[2];
                    event_user(7);
                    _is_close = false;
                }
            }
            
            if (_is_close)
            {
                event_user(4);
                scr_allturn();
            }
        }
    }
}
catch (_error)
{
    __show_debug_message("Сould not find any instance o_controller");
}
