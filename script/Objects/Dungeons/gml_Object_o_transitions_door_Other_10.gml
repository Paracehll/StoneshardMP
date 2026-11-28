if (instance_exists(o_player))
{
    if (ds_list_empty(o_player.lock_turn))
    {
        if (alarm[4] <= 0 && !scr_unitTurnGetTime() && alarm[7] <= 0)
        {
            var _is_execute = false;
            
            with (o_transitions_door)
            {
                if (alarm[7])
                {
                    _is_execute = true;
                    break;
                }
            }
            
            if (!_is_execute)
            {
                alarm[7] = room_speed / 2;
                scr_global_turn();
                var _is_battle = scr_getAgredMobsCount(true, false, false);
                
                if (!_is_battle)
                    overlay = scr_guiCreateSimple(global.guiBaseContainerVisible, 4019);
                
                with (o_player)
                {
                    alarm[1] = 1;
                    lock_movement = true;
                }
            }
        }
    }
}
