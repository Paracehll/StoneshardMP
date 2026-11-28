if (instance_exists(owner))
{
    if (owner.object_index != o_trade_inventory)
    {
        var _timestamp = ds_map_find_value(data, "Timestamp");
        
        if (!__is_undefined(_timestamp))
        {
            var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
            
            if (_hoursPassed > 0)
                scr_consum_food_change(_hoursPassed);
        }
        else if (roomEntityTag == "drop")
        {
            _timestamp = scr_timeGetTimestamp();
            ds_map_replace(data, "Timestamp", _timestamp);
        }
    }
    else
    {
        ds_map_delete(data, "Timestamp");
    }
}
