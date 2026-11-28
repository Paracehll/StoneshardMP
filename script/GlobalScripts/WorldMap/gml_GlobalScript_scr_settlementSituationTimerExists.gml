function scr_settlementSituationTimerExists(arg0)
{
    return (ds_map_find_value_ext(arg0, "timerDataMap", -1) == -1) ? false : true;
}
