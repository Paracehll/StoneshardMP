function scr_tl_hover_price()
{
    if (!instance_exists(o_trade_inventory) || base_price == 0)
        return -1;
    
    if (variable_global_exists("tl_menu_full_price") && !global.tl_menu_full_price)
        return -1;
    
    var stackMod = 1;
    
    if (can_stack)
        stackMod = stack;
    
    var durable = 1;
    
    if (object_index == o_inv_slot || duration > 0)
    {
        if (price_durability_change)
        {
            var maxDur = scr_inv_atr("MaxDuration", 1);
            var durShare = (maxDur > 0) ? (scr_inv_atr("Duration", 1) / maxDur) : 1;
            durable = (durShare >= 0.75) ? durShare : power(durShare, 1.3);
        }
    }
    else if (max_charge > 1 && price_durability_change)
    {
        var chargeShare = charge / max_charge;
        durable = (chargeShare >= 0.75) ? chargeShare : power(chargeShare, 1.3);
    }
    
    return round(base_price * durable * stackMod);
}
