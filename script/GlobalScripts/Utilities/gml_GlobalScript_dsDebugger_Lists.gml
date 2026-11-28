function __dsDebuggerListCreate()
{
    var _list = ds_list_create();
    return _list;
}

function __dsDebuggerListDestroy(arg0)
{
    if (!__is_undefined(arg0) && ds_exists(arg0, ds_type_list))
        ds_list_destroy(arg0);
    
    return -4;
}

function __dsDebuggerListClear(arg0)
{
    if (!__is_undefined(arg0) && ds_exists(arg0, ds_type_list))
        ds_list_clear(arg0);
    
    return arg0;
}

function __dsDebuggerListIterator(arg0, arg1)
{
}
