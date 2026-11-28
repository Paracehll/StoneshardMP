function scr_npc_get_global_data(arg0 = id_name, arg1 = -4, arg2 = -4)
{
    if (arg1 == -4 || arg2 == -4)
    {
        arg1 = village_xy[0];
        arg2 = village_xy[1];
    }
    
    var _global_npc_data = scr_globaltile_get("npc_data", arg1, arg2);
    
    if (_global_npc_data >= 0)
        return ds_map_find_value_ext(_global_npc_data, arg0, -4);
    
    return -4;
}

function scr_npc_destroy_global_data(arg0 = id_name, arg1 = -4, arg2 = -4)
{
    if (arg1 == -4 || arg2 == -4)
    {
        arg1 = village_xy[0];
        arg2 = village_xy[1];
    }
    
    var _global_npc_data = scr_globaltile_get("npc_data", arg1, arg2);
    
    if (_global_npc_data >= 0)
    {
        var _npc_data = ds_map_find_value_ext(_global_npc_data, arg0, -4);
        
        if (_npc_data != -4)
        {
            _npc_data = __dsDebuggerMapDestroy(_npc_data);
            ds_map_delete(_global_npc_data, arg0);
        }
    }
}
