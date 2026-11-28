function __dsDebuggerMapCreate()
{
    var _map = ds_map_create();
    return _map;
}

function __dsDebuggerMapDestroy(arg0)
{
    if (!__is_undefined(arg0) && ds_exists(arg0, ds_type_map))
        ds_map_destroy(arg0);
    
    return -4;
}

function __dsDebuggerMapClear(arg0)
{
    if (!__is_undefined(arg0) && ds_exists(arg0, ds_type_map))
        ds_map_clear(arg0);
    
    return arg0;
}

function __dsDebuggerJsonDecode(arg0)
{
    var _map = -1;
    
    repeat (100)
    {
        _map = json_decode(arg0);
        
        if (_map != -1)
            break;
    }
    
    return _map;
}

function __dsDebuggerMapIterator(arg0, arg1)
{
}
