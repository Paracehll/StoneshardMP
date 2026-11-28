var _target = target_id;

if (!lock_movement && _target > 0 && instance_exists(_target) && can_press_gui() && !scr_unitTurnGetTime())
{
    with (o_player)
    {
        if (!object_is_ancestor(_target.object_index, o_loot))
        {
            if (!_target.is_broke)
            {
                if (ds_list_empty(lock_turn) && !path_exists(path))
                {
                    var _is_attack = global.attack_mode_on && _target.can_broke && ds_list_empty(lock_attack);
                    
                    if (_is_attack)
                    {
                        if (scr_can_interract_posgrid(_target, range))
                        {
                            with (_target)
                                event_user(1);
                        }
                    }
                    else if (scr_can_interract_posgrid(_target, _target.in_grid))
                    {
                        with (_target)
                            event_user(0);
                        
                        scr_setside(_target);
                    }
                    
                    with (o_player)
                        scr_stop_player();
                }
            }
            else if (ds_list_empty(lock_attack))
            {
                with (_target)
                    event_user(1);
            }
        }
    }
}
