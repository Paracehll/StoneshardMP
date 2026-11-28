function scr_bounty_shop_count_stock()
{
    var _trade = argument[0];
    var _count = 0;
    
    with (o_inv_slot)
    {
        if (instance_exists(owner) && owner == _trade && !slotDestroyed && object_index != o_inv_moneybag_trade)
            _count++;
    }
    
    return _count;
}
