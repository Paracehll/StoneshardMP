function scr_camera_set_target(arg0, arg1 = true, arg2 = 0, arg3 = 0)
{
    if (!instance_exists(arg0))
    {
        debug_print("scr_camera_set_target target doesn't exist", arg0);
        exit;
    }
    
    with (oCamera)
    {
        scr_camera_drag_reset();
        offsetX = arg2;
        offsetY = arg3;
        following_target = (instance_exists(oCameraStatic) && is_player(arg0)) ? 4042 : arg0;
        
        if (!arg1)
        {
            if (object_is_ancestor(following_target.object_index, o_unit))
            {
                x = following_target.draw_x + offsetX;
                y = following_target.draw_y + offsetY;
            }
            else
            {
                x = following_target.x + offsetX;
                y = following_target.y + offsetY;
            }
        }
    }
}
