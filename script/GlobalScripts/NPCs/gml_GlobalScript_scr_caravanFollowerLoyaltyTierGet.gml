function scr_caravanFollowerLoyaltyTierGet(arg0)
{
    var _key = "N/A";
    var _orderArray = scr_caravanFollowerLoyaltyTiersGetOrder();
    var _orderArrayLength = array_length(_orderArray);
    arg0 = clamp(arg0, 0, 100);
    
    for (var _i = 0; _i < _orderArrayLength; _i++)
    {
        var _tierKey = _orderArray[_i];
        var _tierRange = scr_caravanFollowerLoyaltyTierGetRange(_tierKey);
        
        if (arg0 >= _tierRange[0] && arg0 <= _tierRange[1])
        {
            _key = _tierKey;
            break;
        }
    }
    
    return _key;
}
