function scr_settlementSituationConnectionPassed(arg0)
{
    var _connectionDataMap = ds_map_find_value_ext(arg0, "connectionDataMap", -1);
    
    if (_connectionDataMap == -1)
        return false;
    else
        return ds_map_find_value(_connectionDataMap, "passed");
}
