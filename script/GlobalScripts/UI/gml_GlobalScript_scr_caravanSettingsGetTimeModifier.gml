function scr_caravanSettingsGetTimeModifier()
{
    var _modifier = 1;
    
    if (scr_caravanUpgradeIsOpen("Wheels2"))
        _modifier -= 0.2;
    
    if (scr_caravanUpgradeIsOpen("Horses2"))
        _modifier -= 0.2;
    
    _modifier -= (scr_caravanFollowerPerksModifiersGetValue("caravanSpeed") / 100);
    return _modifier;
}
