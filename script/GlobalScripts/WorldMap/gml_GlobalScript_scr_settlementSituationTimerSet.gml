function scr_settlementSituationTimerSet(arg0, arg1)
{
    var _timerDataMap = ds_map_find_value_ext(arg0, "timerDataMap", -1);
    
    if (_timerDataMap == -1)
    {
        _timerDataMap = __dsDebuggerMapCreate();
        ds_map_add_map(arg0, "timerDataMap", _timerDataMap);
    }
    
    ds_map_set(_timerDataMap, "timestamp", scr_timeGetTimestamp());
    ds_map_set(_timerDataMap, "duration", arg1);
}
