function astar_dll_init()
{
}

function astar_dll_buffers_set(arg0, arg1)
{
    return path_find_buffers_set(arg0, arg1);
}

function astar_dll_buffers_mask_set(arg0, arg1)
{
    return path_find_grid_type_buffers_set(arg0, arg1);
}

function astar_dll_path_find(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    var _resul = path_find(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
    return _resul == 1;
}

function astar_dll_path_mask_find(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7)
{
    var _resul = path_find_with_types(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7);
    return _resul == 1;
}

function astar_dll_error_get()
{
    return path_find_error();
}
