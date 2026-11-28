event_inherited();

if (!instance_exists(o_player) || slotDestroyed)
    exit;

if (ds_map_find_value(data, "is_fire") == true && !is_deactivated)
{
    if (duration_change != 0)
    {
        scr_inv_atr_incr("Duration", -duration_change / 100);
        
        if (scr_atr("Duration") < 0)
            scr_atr_set("Duration", 0);
    }
    else if (charge)
    {
        charge -= 1;
        ds_map_replace(data, "charge", charge);
    }
    
    if (o_player.isGround == -1 || (duration_change && scr_inv_atr("Duration") <= 0) || (!duration_change && charge <= 0))
        scr_torch_off();
}
