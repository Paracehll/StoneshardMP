function scr_settlementReputationLogCreate(arg0, arg1, arg2 = "N/A", arg3 = "N/A", arg4 = -4)
{
    var _logDataMap = __dsDebuggerMapCreate();
    ds_map_set(_logDataMap, "type", arg0);
    ds_map_set(_logDataMap, "reputation", arg1);
    ds_map_set(_logDataMap, "locationTitleKey", arg2);
    ds_map_set(_logDataMap, "questKey", arg3);
    ds_map_set(_logDataMap, "contractIndex", arg4);
    return _logDataMap;
}
