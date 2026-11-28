function scr_caravanStashIsAvailable(arg0 = global.playerGridX, arg1 = global.playerGridY)
{
    if (0 || global.playerGridX == -4)
        return false;
    
    var _isAvailable = false;
    var _distance = scr_caravanPositionGetDistance(arg0, arg1);
    var _tileType = scr_globaltile_get("Type", arg0, arg1);
    
    if (_distance == 0 || _tileType == "Settlement")
    {
        var _tradeRange = 2 + scr_caravanFollowerPerksModifiersGetValue("caravanTradeRange");
        
        if (scr_caravanUpgradeIsOpen("Pigeon"))
            _tradeRange += 1;
        
        if (scr_caravanUpgradeIsOpen("Rep"))
            _tradeRange += 2;
        
        _isAvailable = _distance <= _tradeRange;
    }
    
    return _isAvailable;
}
