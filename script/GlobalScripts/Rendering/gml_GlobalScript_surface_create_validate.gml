function surface_create_validate(arg0, arg1, arg2, arg3 = false, arg4 = false)
{
    if (surface_exists(arg0) && (surface_get_width(arg0) != arg1 || surface_get_height(arg0) != arg2))
    {
        surface_free(arg0);
        arg0 = -1;
    }
    
    if (!surface_exists(arg0))
    {
        arg0 = surface_create(arg1, arg2);
        
        if (arg4)
            arg3 = true;
    }
    
    if (arg3)
    {
        surface_set_target(arg0);
        draw_clear_alpha(c_black, 0);
        __surface_reset_target();
    }
    
    return arg0;
}
