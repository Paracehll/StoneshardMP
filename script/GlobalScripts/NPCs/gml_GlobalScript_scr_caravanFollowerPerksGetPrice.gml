function scr_caravanFollowerPerksGetPrice(arg0, arg1)
{
    var _loyalty = scr_caravanFollowerLoyaltyGet(arg1);
    var discount = 0;
    
    if (_loyalty >= 75)
        discount += 10;
    
    if (_loyalty >= 100)
        discount += 10;
    
    return math_round(arg0 * (1 - (discount / 100)));
    return arg0;
}
