function scr_timeSet(arg0 = 0, arg1 = 0, arg2 = 0, arg3 = 0, arg4 = 0)
{
    ds_map_set(global.timeDataMap, "seconds", arg0);
    ds_map_set(global.timeDataMap, "minutes", arg1);
    ds_map_set(global.timeDataMap, "hours", arg2);
    ds_map_set(global.timeDataMap, "days", arg3);
    ds_map_set(global.timeDataMap, "months", arg4);
}
