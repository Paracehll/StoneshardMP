event_inherited();

if (is_new)
{
    ds_map_replace(data, "use_kd", 0);
}
else
{
    var _timestamp = ds_map_find_value(data, "Timestamp");
    
    if (!__is_undefined(_timestamp))
    {
        var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
        
        if (_hoursPassed > 0)
            ds_map_set(data, "use_kd", max(0, ds_map_find_value_ext(data, "use_kd", 0) - _hoursPassed));
    }
}
