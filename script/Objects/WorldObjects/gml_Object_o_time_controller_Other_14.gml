var _time_period_prev = time_period;

if (ds_map_find_value(global.timeDataMap, "hours") >= 6 && ds_map_find_value(global.timeDataMap, "hours") < 12)
{
    time_period = 0;
    time_period_text_debug = "morning";
}
else if (ds_map_find_value(global.timeDataMap, "hours") >= 12 && ds_map_find_value(global.timeDataMap, "hours") < 19)
{
    time_period = 1;
    time_period_text_debug = "day";
}
else if (ds_map_find_value(global.timeDataMap, "hours") >= 19 && ds_map_find_value(global.timeDataMap, "hours") < 23)
{
    time_period = 2;
    time_period_text_debug = "evening";
}
else
{
    time_period = 3;
    time_period_text_debug = "night";
}

if (time_period != _time_period_prev)
    event_user(5);
