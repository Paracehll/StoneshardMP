function scr_globaltile_situations_init(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        exit;
    
    var _situationsDataMap = scr_globaltile_get("situationsDataMap", arg0, arg1, -1, global.globaltile_lookup_save);
    
    if (_situationsDataMap == -1)
    {
        _situationsDataMap = __dsDebuggerMapCreate();
        ds_map_set(_situationsDataMap, "mainMap", -1);
        ds_map_set(_situationsDataMap, "economicMap", -1);
        ds_map_set(_situationsDataMap, "economicKeyNext", "N/A");
        ds_map_add_list(_situationsDataMap, "queueList", __dsDebuggerListCreate());
        scr_globaltile_set_map("situationsDataMap", _situationsDataMap, arg0, arg1, 0);
    }
    
    return _situationsDataMap;
}
