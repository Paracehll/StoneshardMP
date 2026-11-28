if (instance_exists(o_controller))
{
    if (global.floor_counter == 0 && ds_map_find_value(data, "use_kd") == 0 && !o_controller.inhouse)
    {
        if (ds_map_find_value(global.timeDataMap, "hours") >= 21 || ds_map_find_value(global.timeDataMap, "hours") <= 5)
        {
            var _buff = choose(6099, 6129);
            scr_effect_create(_buff, 2880);
        }
        else
        {
            var _buff = choose(6108, 6119);
            scr_effect_create(_buff, 1440);
        }
        
        ds_map_set(data, "use_kd", 24);
        charge++;
        var _timestamp = scr_timeGetTimestamp();
        ds_map_replace(data, "Timestamp", _timestamp);
        event_inherited();
    }
}
