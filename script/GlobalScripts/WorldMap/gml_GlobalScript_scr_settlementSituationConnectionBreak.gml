function scr_settlementSituationConnectionBreak(arg0, arg1)
{
    var _connectionDataMap = ds_map_find_value_ext(arg0, "connectionDataMap", -1);
    
    if (_connectionDataMap != -1)
    {
        if (ds_map_find_value(_connectionDataMap, "key") == arg1)
            ds_map_set(_connectionDataMap, "passed", true);
    }
}
