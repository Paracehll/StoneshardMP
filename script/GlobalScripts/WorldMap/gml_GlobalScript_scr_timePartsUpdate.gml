function scr_timePartsUpdate(arg0)
{
    repeat (arg0)
    {
        ds_map_set_post(global.timeDataMap, "minutes", ds_map_find_value(global.timeDataMap, "minutes") + 1);
        scr_timeEveryMinuteTrigger();
        
        if (ds_map_find_value(global.timeDataMap, "minutes") == 60)
        {
            ds_map_set_post(global.timeDataMap, "hours", ds_map_find_value(global.timeDataMap, "hours") + 1);
            ds_map_set(global.timeDataMap, "minutes", 0);
            scr_timeEveryHourTrigger();
        }
        
        if (ds_map_find_value(global.timeDataMap, "hours") == 24)
        {
            ds_map_set_post(global.timeDataMap, "days", ds_map_find_value(global.timeDataMap, "days") + 1);
            ds_map_set(global.timeDataMap, "hours", 0);
            scr_timeEveryDayTrigger();
        }
        
        if (ds_map_find_value(global.timeDataMap, "days") == 30)
        {
            ds_map_set_post(global.timeDataMap, "months", ds_map_find_value(global.timeDataMap, "months") + 1);
            ds_map_set(global.timeDataMap, "days", 0);
            scr_timeEveryMonthTrigger();
        }
    }
}
