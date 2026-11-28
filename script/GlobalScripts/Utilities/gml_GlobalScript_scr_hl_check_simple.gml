function scr_hl_check_simple()
{
    if (!instance_exists(o_player))
        return false;
    
    if (scr_camera_drag_get() && !object_is(object_index, 7036) && !object_is(object_index, 7044) && !object_is(object_index, 7123) && !object_is(object_index, 2566) && !object_is(object_index, 8535) && !object_is(object_index, 1307) && !object_is(object_index, 6078) && !object_is(object_index, 8529) && !object_is(object_index, 3572) && !object_is(object_index, 677))
        return false;
    
    if (scr_is_cutscene())
        return false;
    
    with (o_floor_target)
    {
        if (position_meeting(mouse_x, mouse_y, o_nameplate))
            image_xscale = 0;
    }
    
    return true;
}
