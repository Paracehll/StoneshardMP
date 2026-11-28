event_inherited();

switch (guiInteractiveState)
{
    case 0:
        var _sideOffsetY = on_panel ? -6 : -2;
        hoverID = scr_hoverCreate(id, id, 3643, [1, 0, 0, _sideOffsetY]);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
    
    case 4:
        if (instance_exists(o_player) && image_index == 0 && !scr_instance_exists_in_list(5928, o_player.buffs) && !scr_instance_exists_in_list(361, o_player.buffs))
        {
            if (!global.skill_select && alarm[2] == -1)
            {
                if (!scr_is_cutscene() && (!check_can_press || can_press_gui()) && (scr_is_ground(o_player.xx, o_player.yy) != -1 || !check_isGround))
                {
                    if (!is_activate)
                    {
                        if (is_allow_actions() && !instance_exists(o_contract_button))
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
                            global.skill_can_cast = false;
                            alarm[10] = 1;
                        }
                    }
                    else
                    {
                        event_user(0);
                    }
                    
                    alarm[2] = alarmDelay;
                }
            }
        }
        
        pressed = false;
        can_pick = false;
        break;
}
