function scr_raycast_array(arg0, arg1, arg2, arg3, arg4 = true, arg5 = 1)
{
    global.__raycast_array = [];
    scr_raycast(arg0, arg1, arg2, arg3, function(arg0, arg1)
    {
        array_push(global.__raycast_array, [arg0, arg1]);
    });
    return global.__raycast_array;
}
