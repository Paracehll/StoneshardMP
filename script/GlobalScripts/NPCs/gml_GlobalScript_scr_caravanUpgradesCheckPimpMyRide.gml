function scr_caravanUpgradesCheckPimpMyRide()
{
    if (!steam_get_achievement("Pimp_My_Ride"))
    {
        var _upgradesArray = array_concat(scr_caravanUpgradesBranchGet("Cooking"), scr_caravanUpgradesBranchGet("Resting"), scr_caravanUpgradesBranchGet("Logistics"), scr_caravanUpgradesBranchGet("Communications"));
        var _upgradesArrayLength = array_length(_upgradesArray);
        var _areUpgradesOpen = true;
        
        for (var _i = 0; _i < _upgradesArrayLength; _i++)
        {
            var _upgradeKey = _upgradesArray[_i];
            
            if (_upgradeKey == "Alchemy")
                continue;
            
            if (!scr_caravanUpgradeIsOpen(_upgradeKey))
            {
                _areUpgradesOpen = false;
                break;
            }
        }
        
        if (_areUpgradesOpen)
            steam_set_achievement("Pimp_My_Ride");
    }
}
