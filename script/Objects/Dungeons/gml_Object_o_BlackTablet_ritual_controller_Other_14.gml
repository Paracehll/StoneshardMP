if (scr_dialogue_check_time_range("22:00", "05:00"))
{
    var _wave = scr_globaltile_get("blacktablet_spawn_wave");
    
    if (ds_map_find_value(global.timeDataMap, "hours") >= 22 || ds_map_find_value(global.timeDataMap, "hours") < (_wave + 2))
        scr_timeUpdate(0, max(1, _wave));
}
