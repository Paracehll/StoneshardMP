function scr_collision_on_segment(arg0, arg1, arg2, arg3, arg4 = false)
{
    if (!arg4)
    {
        arg0 = arg0 div 26;
        arg1 = arg1 div 26;
        arg2 = arg2 div 26;
        arg3 = arg3 div 26;
    }
    
    return scr_raycast_mod(arg0, arg1, arg2, arg3, raycast_callback_astar);
}
