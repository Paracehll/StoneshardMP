switch (guiInteractiveState)
{
    case 0:
        hoverID = scr_hoverCreate(id, id, 666, [0, 1, -8, 0, 2, 1, 8, 0, 1, 0, 0, -8, 1, 2, 0, 8]);
        enter = true;
        break;
    
    case 1:
        alarm[0] = -1;
        pressed = false;
        enter = false;
        hoverID = scr_hoverDestroy(hoverID);
        break;
    
    case 2:
        pressed = true;
        break;
    
    case 3:
        if (pressed && !global.skill_activate && is_open && !passive && !select && !is_enemy_skill && !global.skill_select)
        {
            if (alarm[0] == -1)
                alarm[0] = room_speed / 4;
        }
        
        break;
    
    case 4:
        if (!is_enemy_skill)
        {
            if (scr_atr("SP") > 0 && can_learn && !is_lock && !is_open && !global.skill_activate)
            {
                with (scr_guiCreateContainer(global.guiBaseContainerVisible, 5792))
                {
                    owner = other.id;
                    text = ds_list_find_value(global.skill_menu, 5) + scr_actionsLogGetSpace() + scr_actionsLogGetSymbol("openQuote") + other.name + scr_actionsLogGetSymbol("closeQuote") + scr_actionsLogGetSymbol("dot");
                }
                
                hoverID = scr_hoverDestroy(hoverID, false);
                audio_play_sound(snd_gui_skill_tier_learn, 3, 0);
            }
        }
        
        pressed = false;
        break;
    
    case 22:
        if (select)
        {
            depth = start_depth;
            select = false;
            global.skill_select = false;
            
            if (!scr_skill_change(collision_point(x, y, o_abilities, 0, 1)))
                scr_skill_change(collision_point(x, y, o_skill_slot, 0, 0));
            
            scr_guiPositionOffsetUpdate(id, 0, 0);
            audio_play_sound(snd_gui_drop_ico, 3, 0);
        }
        
        pressed = false;
        break;
    
    case 25:
        if (select)
        {
            depth = start_depth;
            select = false;
            global.skill_select = false;
            scr_guiPositionOffsetUpdate(id, 0, 0);
            audio_play_sound(snd_gui_drop_ico, 3, 0);
        }
        
        pressed = false;
        break;
    
    case 37:
        if (select)
            scr_guiPositionOffsetUpdate(id, guiPositionOffsetLeft + global.guiMouseDeltaX, guiPositionOffsetTop + global.guiMouseDeltaY);
}
