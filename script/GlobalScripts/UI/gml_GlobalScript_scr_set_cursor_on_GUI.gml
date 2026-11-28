function scr_set_cursor_on_GUI()
{
    var collision = true;
    
    if (argument_count > 1)
        collision = collision_point(mouse_x, mouse_y, argument[1], 0, 0);
    
    if (instance_exists(o_player))
    {
        if (collision)
            cursor = argument[0];
    }
}
