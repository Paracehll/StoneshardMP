function __dsDebuggerGridCreate(arg0, arg1)
{
    var _grid = ds_grid_create(arg0, arg1);
    return _grid;
}

function __dsDebuggerGridDestroy(arg0)
{
    if (!__is_undefined(arg0) && ds_exists(arg0, ds_type_grid))
        ds_grid_destroy(arg0);
    
    return -4;
}
