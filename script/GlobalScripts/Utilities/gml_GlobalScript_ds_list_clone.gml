function ds_list_clone(arg0)
{
    var _map = __dsDebuggerMapCreate();
    ds_map_add_list(_map, "list", arg0);
    var _cloneMap = ds_map_clone(_map);
    var _cloneList = ds_map_find_value(_cloneMap, "list");
    ds_map_delete(_map, "list");
    ds_map_delete(_cloneMap, "list");
    _map = __dsDebuggerMapDestroy(_map);
    _cloneMap = __dsDebuggerMapDestroy(_cloneMap);
    return _cloneList;
}
