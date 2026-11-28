switch (guiInteractiveState)
{
    case 0:
        enter = true;
        break;
    
    case 1:
        alarm[0] = -1;
        enter = false;
        pressed = false;
        can_pick = false;
        break;
    
    case 2:
        pressed = true;
        break;
    
    case 3:
        if (!pressed)
            exit;
        
        if (instance_exists(o_gui_no_click))
            exit;
        
        if (scr_is_cutscene())
            exit;
        
        if (!alarm[10])
        {
            if (instance_exists(o_floor_target))
            {
                if (o_floor_target.can_move)
                {
                    if (!global.skill_select && !global.skill_activate)
                    {
                        can_pick = true;
                        
                        if (alarm[0] < 0)
                            alarm[0] = room_speed / 4;
                    }
                }
            }
        }
        
        break;
    
    case 22:
        var real_num = number;
        pressed = false;
        can_pick = false;
        
        if (select)
        {
            var object = collision_point(x, y, o_abilities, 0, 1);
            
            if (object > 0)
            {
                var _swap = true;
                
                if (object_is_ancestor(object.object_index, o_Attitude))
                {
                    if (!object.on_panel)
                        _swap = false;
                }
                
                if (_swap)
                {
                    scr_skill_swap(id, object);
                    
                    if (object_is_ancestor(object_index, o_Attitude) && !on_panel)
                    {
                        with (object)
                        {
                            var list = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number);
                            
                            if (real_num >= 10)
                            {
                                if (o_skill_fast_panel.set_number >= (o_skill_fast_panel.max_number - 1))
                                    list = ds_list_find_value(o_skill_fast_panel.skills, 0);
                                else
                                    list = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number + 1);
                                
                                real_num -= 10;
                            }
                            
                            ds_list_replace(list, real_num, -4);
                            instance_destroy();
                        }
                    }
                }
            }
            else
            {
                object = collision_point(x, y, o_skill_slot, 0, 0);
                
                if (object > 0)
                {
                    scr_skill_swap(id, object);
                }
                else if (y < ((global.cameraY + global.cameraHeight) - 60))
                {
                    if (object_is_ancestor(object_index, o_Attitude) && !on_panel)
                    {
                        select = false;
                    }
                    else
                    {
                        var list = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number);
                        
                        if (real_num >= 10)
                        {
                            if (o_skill_fast_panel.set_number >= (o_skill_fast_panel.max_number - 1))
                                list = ds_list_find_value(o_skill_fast_panel.skills, 0);
                            else
                                list = ds_list_find_value(o_skill_fast_panel.skills, o_skill_fast_panel.set_number + 1);
                            
                            real_num -= 10;
                        }
                        
                        ds_list_replace(list, real_num, -4);
                        instance_destroy();
                    }
                }
            }
            
            depth = start_depth;
            select = false;
            global.skill_select = false;
            scr_guiPositionOffsetUpdate(id, 0, 0);
        }
        
        break;
    
    case 37:
        if (select)
            scr_guiPositionOffsetUpdate(id, guiPositionOffsetLeft + global.guiMouseDeltaX, guiPositionOffsetTop + global.guiMouseDeltaY);
        
        break;
}
