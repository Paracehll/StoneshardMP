function ds_map_change_list(arg0, arg1, arg2)
{
    if (ds_map_exists(arg0, arg1))
    {
        assert(ds_map_is_list(arg0, arg1), "Cannot modify a value that is not a list");
        
        if (ds_map_is_list(arg0, arg1))
            __dsDebuggerListDestroy(ds_map_find_value(arg0, arg1));
        
        ds_map_delete(arg0, arg1);
    }
    
    ds_map_add_list(arg0, arg1, arg2);
    return arg2;
}
