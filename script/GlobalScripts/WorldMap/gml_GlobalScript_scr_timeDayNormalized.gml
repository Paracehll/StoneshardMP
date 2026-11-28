function scr_timeDayNormalized()
{
    return ((ds_map_find_value(global.timeDataMap, "hours") * 60) + ds_map_find_value(global.timeDataMap, "minutes")) / 1440;
}
