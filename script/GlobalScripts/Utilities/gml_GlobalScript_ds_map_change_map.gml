function ds_map_change_map(arg0, arg1, arg2)
{
    if (ds_map_exists(arg0, arg1))
    {
        assert(ds_map_is_map(arg0, arg1), "Cannot modify a value that is not a map");
        
        if (ds_map_is_map(arg0, arg1))
            __dsDebuggerMapDestroy(ds_map_find_value(arg0, arg1));
        
        ds_map_delete(arg0, arg1);
    }
    
    ds_map_add_map(arg0, arg1, arg2);
    return arg2;
}
