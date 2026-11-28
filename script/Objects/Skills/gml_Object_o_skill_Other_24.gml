event_inherited();

switch (guiInteractiveState)
{
    case 0:
        hoverID = scr_hoverCreate(id, id, 666, [1, 0, 0, -6]);
        break;
    
    case 1:
        alarm[0] = -1;
        can_pick = false;
        pressed = false;
        hoverID = scr_hoverDestroy(hoverID);
        break;
    
    case 4:
        if (!global.skill_select)
        {
            if (instance_exists(o_floor_target))
            {
                if (o_floor_target.can_move)
                {
                    if (instance_exists(o_player))
                    {
                        if (!alarm[10])
                        {
                            if (!scr_is_cutscene())
                            {
                                if (is_allow_actions())
                                {
                                    with (o_player)
                                    {
                                        context_target_id = -4;
                                        
                                        if (path || is_moving)
                                        {
                                            scr_stop_player();
                                            exit;
                                        }
                                    }
                                    
                                    event_user(2);
                                }
                            }
                        }
                    }
                }
            }
        }
        
        alarm[0] = -1;
        can_pick = false;
        pressed = false;
        scr_guiPositionOffsetUpdate(id, 0, 0);
        break;
    
    case 20:
        if (is_activate && !alarm[10])
        {
            if (pointed == "Target Point")
            {
                target = 6999;
            }
            else if (target_group != -4)
            {
                target = collision_point(mouse_x, mouse_y, target_group, 0, 0);
            }
            else
            {
                target = collision_point(mouse_x, mouse_y, o_enemy, 0, 0);
                
                if (target < 0)
                {
                    target = collision_point(mouse_x, mouse_y, o_abstract_stuff, 0, 0);
                    
                    if (target)
                    {
                        if (!target.can_broke)
                            target = -4;
                    }
                }
            }
            
            if (max_use == 1)
            {
                if (target > 0 || range == 0)
                {
                    event_user(1);
                }
                else if (pointed == "Target Area")
                {
                    target = 6999;
                    event_user(1);
                }
                else
                {
                    audio_play_sound(snd_mouse_skill_denied, 3, 0);
                    
                    if (lock_movement)
                    {
                        with (o_player)
                            lock_movement = false;
                    }
                }
            }
            else
            {
                event_user(10);
            }
        }
        
        break;
    
    case 23:
        event_user(15);
        break;
}
