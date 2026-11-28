function scr_smokeDisable()
{
    if (ds_map_find_value(global.smokeDataMap, "active"))
    {
        ds_map_set(global.smokeDataMap, "active", false);
        ds_map_set(global.smokeDataMap, "currentDuration", 0);
        ds_map_set(global.smokeDataMap, "duration", 0);
    }
}
