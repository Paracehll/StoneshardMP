function scr_bounty_shop_get_rank()
{
    var _points = clamp(argument[0], 0, 10000);
    
    if (_points >= 10000)
        return 7;
    
    if (_points >= 8500)
        return 6;
    
    if (_points >= 7000)
        return 5;
    
    if (_points >= 5000)
        return 4;
    
    if (_points >= 3000)
        return 3;
    
    if (_points >= 1500)
        return 2;
    
    if (_points >= 500)
        return 1;
    
    return 0;
}
