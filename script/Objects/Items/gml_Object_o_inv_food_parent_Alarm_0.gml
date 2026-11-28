event_inherited();

if (is_new)
{
    if (__is_undefined(ds_map_find_value(global.consum_stat_data, idName)))
    {
        __show_debug_message(object_get_name(object_index));
        exit;
    }
    
    var _fresh = ds_map_find_value(ds_map_find_value(global.consum_stat_data, idName), "Fresh");
    can_change = false;
    
    if (is_real(_fresh) && _fresh > 0)
    {
        ds_map_replace(data, "Fresh", _fresh);
        
        if (roomEntityTag == "drop")
        {
            var _timestamp = scr_timeGetTimestamp();
            ds_map_replace(data, "Timestamp", _timestamp);
            can_change = true;
        }
    }
}
else if (__is_undefined(ds_map_find_value(data, "Fresh")) || object_is_ancestor(object_index, o_abstractGrow))
{
    can_change = false;
}
else
{
    alarm[8] = 1;
}
