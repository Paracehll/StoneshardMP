function scr_settlementSituationConnectionSet(arg0, arg1)
{
    var _connectionDataMap = ds_map_find_value_ext(arg0, "connectionDataMap", -1);
    
    if (_connectionDataMap == -1)
    {
        _connectionDataMap = __dsDebuggerMapCreate();
        ds_map_add_map(arg0, "connectionDataMap", _connectionDataMap);
    }
    
    ds_map_set(_connectionDataMap, "passed", false);
    ds_map_set(_connectionDataMap, "key", arg1);
}
