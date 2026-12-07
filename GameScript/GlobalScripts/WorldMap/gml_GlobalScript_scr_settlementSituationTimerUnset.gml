function scr_settlementSituationTimerUnset(arg0)
{
    var _timerDataMap = ds_map_find_value_ext(arg0, "timerDataMap", -1);
    
    if (_timerDataMap != -1)
    {
        _timerDataMap = __dsDebuggerMapDestroy(_timerDataMap);
        ds_map_delete(arg0, "timerDataMap");
    }
}
