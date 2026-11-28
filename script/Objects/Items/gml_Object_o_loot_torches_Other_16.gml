event_inherited();

if (ds_map_find_value(data, "is_fire") == true)
{
    if (duration_change)
    {
        scr_inv_atr_incr("Duration", -duration_change / 100);
        
        if (scr_inv_atr("Duration") <= 0)
        {
            scr_atr_set("Duration", 0);
            scr_torch_off(false, false);
        }
    }
    else if (charge)
    {
        charge -= 1;
        ds_map_replace(data, "charge", charge);
        
        if (charge <= 0)
        {
            ds_map_replace(data, "charge", 0);
            charge = 0;
            scr_torch_off(false, false);
        }
    }
}
