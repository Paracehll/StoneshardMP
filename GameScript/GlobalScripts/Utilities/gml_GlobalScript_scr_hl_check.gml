function scr_hl_check()
{
    if (object_is_ancestor(object_index, o_loot))
    {
        if (!position_meeting(mouse_x, mouse_y, id))
            return false;
    }
    else if (scr_cursor_get_pointed_instance() != id)
    {
        return false;
    }
    
    if (instance_exists(o_player))
    {
        if (!position_meeting(global.guiMouseX, global.guiMouseY, c_GUI))
        {
            if (!scr_isInFog(mouse_x, mouse_y, false))
            {
                var _is_gui_animation = false;
                
                with (o_gui_animation)
                {
                    if (isBlockActions)
                        _is_gui_animation = true;
                }
                
                if (!_is_gui_animation)
                {
                    if (!scr_is_cutscene())
                    {
                        if (object_is_ancestor(object_index, c_container) || object_is_ancestor(object_index, c_abstract_chest) || !scr_camera_drag_get())
                        {
                            var _isTarget = object_is_ancestor(object_index, o_unit);
                            
                            if (instance_exists(o_break_skills))
                                _isTarget = object_is_ancestor(object_index, o_door_parent) || object_is_ancestor(object_index, o_trap) || object_is_ancestor(object_index, o_transitions_door);
                            
                            if (!_isTarget && global.skill_activate)
                                return false;
                            
                            if (_isTarget || !scr_mouse_on_unit())
                            {
                                with (o_floor_target)
                                    image_xscale = 0;
                                
                                return true;
                            }
                        }
                    }
                }
            }
        }
    }
    
    return false;
}
