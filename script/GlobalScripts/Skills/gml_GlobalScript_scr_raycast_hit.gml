function scr_raycast_hit(arg0, arg1, arg2, arg3, arg4)
{
    global.__raycast_hit_x = arg0;
    global.__raycast_hit_y = arg1;
    global.__raycast_hit_len = 0;
    scr_raycast_mod(arg0, arg1, arg2, arg3, raycast_hit_callback_LOS, arg4);
    return [global.__raycast_hit_x, global.__raycast_hit_y, global.__raycast_hit_len];
}

function scr_raycast_collision_hit(arg0, arg1, arg2, arg3)
{
    global.__raycast_hit_x = arg0;
    global.__raycast_hit_y = arg1;
    global.__raycast_hit_len = 0;
    global.__raycast_hit_grid = o_controller.newgrid;
    scr_raycast_mod(arg0, arg1, arg2, arg3, function(arg0, arg1, arg2, arg3, arg4, arg5)
    {
        if (astar_get_cell(global.__raycast_hit_grid, arg0, arg1) == -1)
            return true;
        
        global.__raycast_hit_x = arg0;
        global.__raycast_hit_y = arg1;
        global.__raycast_hit_len++;
        return false;
    });
    return [global.__raycast_hit_x, global.__raycast_hit_y, global.__raycast_hit_len];
}

function raycast_hit_callback_LOS(arg0, arg1, arg2, arg3, arg4, arg5)
{
    if (arg3 & ds_grid_get(arg2, arg0, arg1))
        return true;
    
    global.__raycast_hit_x = arg0;
    global.__raycast_hit_y = arg1;
    global.__raycast_hit_len++;
    return false;
}
