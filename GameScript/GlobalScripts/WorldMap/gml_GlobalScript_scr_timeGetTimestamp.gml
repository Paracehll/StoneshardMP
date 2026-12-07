function scr_timeGetTimestamp()
{
    return ds_map_find_value(global.timeDataMap, "minutes") + (ds_map_find_value(global.timeDataMap, "hours") * 60) + (ds_map_find_value(global.timeDataMap, "days") * 1440) + (ds_map_find_value(global.timeDataMap, "months") * 43200);
}
