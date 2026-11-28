event_inherited();
scr_consum_atr(1);
bar_color = make_color_rgb(90, 255, 160);
ds_map_set(data, "turn", 0);
ds_map_set(data, "quality", UnknownEnum.Value_7);
ds_map_set(data, "Colour", make_colour_rgb(229, 193, 85));
light_blend_color = make_color_rgb(73, 223, 150);

do_time_set = function()
{
    var _timestamp = scr_timeGetTimestamp();
    ds_map_replace(data, "Timestamp", _timestamp);
};

do_time_charge_restore = function(arg0 = -4)
{
    if (instance_exists(owner) && !(ds_map_find_value(data, "is_fire") == true))
    {
        if (owner.object_index != o_trade_inventory)
        {
            if (arg0 == -4)
            {
                var _timestamp = ds_map_find_value(data, "Timestamp");
                
                if (!__is_undefined(_timestamp))
                {
                    var _hoursPassed = scr_timeGetPassed(_timestamp, 2);
                    
                    if (_hoursPassed > 0)
                    {
                        arg0 = _hoursPassed * 120;
                        ds_map_delete(data, "Timestamp");
                    }
                }
            }
            
            if (arg0 != -4)
            {
                charge = min(max_charge, math_round(charge + (arg0 / 3)));
                ds_map_replace(data, "charge", charge);
                ds_map_replace(data, "turn", 0);
            }
        }
        else
        {
            ds_map_delete(data, "Timestamp");
        }
    }
};

enum UnknownEnum
{
    Value_7 = 7
}
