function scr_raycast_mod_array(arg0, arg1, arg2, arg3, arg4 = true, arg5 = false, arg6 = scr_raycast_mod_array_callback_sep)
{
    global.__raycast_array = [];
    scr_raycast_mod(arg0, arg1, arg2, arg3, arg6, 1, arg4, arg5);
    return global.__raycast_array;
}

function scr_raycast_mod_array_callback_sep(arg0, arg1)
{
    array_push(global.__raycast_array, [arg0, arg1]);
}

function scr_raycast_mod_array_callback_cont(arg0, arg1)
{
    array_push(global.__raycast_array, arg0, arg1);
}
