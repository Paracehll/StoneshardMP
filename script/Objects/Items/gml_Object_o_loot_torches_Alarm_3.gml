if (roomEntityTag == "drop" && ds_map_find_value(data, "is_fire") == true)
{
    var _timestamp = ds_map_find_value(data, "Timestamp");
    
    if (!__is_undefined(_timestamp))
    {
        var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
        
        if (_hoursPassed > 0)
        {
            var _turns = _hoursPassed * 120;
            
            if (duration_change)
            {
                scr_inv_atr_incr("Duration", (-duration_change * _turns) / 100);
                
                if (scr_inv_atr("Duration") <= 0)
                {
                    scr_atr_set("Duration", 0);
                    scr_torch_off(false, false);
                }
            }
            else if (charge)
            {
                charge -= _turns;
                ds_map_replace(data, "charge", charge);
                
                if (charge <= 0)
                {
                    charge = 0;
                    ds_map_replace(data, "charge", charge);
                    scr_torch_off(false, false);
                }
            }
            
            _timestamp = scr_timeGetTimestamp();
            ds_map_replace(data, "Timestamp", _timestamp);
        }
    }
    else
    {
        _timestamp = scr_timeGetTimestamp();
        ds_map_replace(data, "Timestamp", _timestamp);
    }
}
