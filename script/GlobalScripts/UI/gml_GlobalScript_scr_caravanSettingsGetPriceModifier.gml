function scr_caravanSettingsGetPriceModifier()
{
    var _modifier = 1;
    
    if (scr_caravanUpgradeIsOpen("Wheels3"))
        _modifier -= 0.1;
    
    if (scr_caravanUpgradeIsOpen("Horses2"))
        _modifier -= 0.1;
    
    _modifier -= (scr_caravanFollowerPerksModifiersGetValue("caravanTravelPrice") / 100);
    return _modifier;
}
