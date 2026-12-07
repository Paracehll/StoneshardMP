function scr_tl_buyer_offer(arg0, arg1, arg2, arg3)
{
    var row = arg0;
    var commIdx = arg1;
    
    if (!is_array(row))
        return -1;
    
    if (commIdx >= 0)
    {
        var unitPrice = scr_tl_at(scr_tl_at(row, 8, []), commIdx, -1);
        
        if (is_real(unitPrice) && unitPrice > 0)
            return unitPrice * arg2;
        
        return -1;
    }
    
    return scr_tl_item_offer(scr_tl_at(row, 23, -1), arg3);
}
