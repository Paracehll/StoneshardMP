function scr_settlementSituationTimerPassed(arg0)
{
    var _timerDataMap = ds_map_find_value_ext(arg0, "timerDataMap", -1);
    
    if (_timerDataMap == -1)
        return false;
    else
        return scr_timeGetPassed(ds_map_find_value(_timerDataMap, "timestamp"), 3) >= ds_map_find_value(_timerDataMap, "duration");
}
