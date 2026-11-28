function scr_settlementSituationConnectionUnset(arg0)
{
    var _connectionDataMap = ds_map_find_value_ext(arg0, "connectionDataMap", -1);
    
    if (_connectionDataMap != -1)
    {
        _connectionDataMap = __dsDebuggerMapDestroy(_connectionDataMap);
        ds_map_delete(arg0, "connectionDataMap");
    }
}
