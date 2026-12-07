function scr_caravanSettingsGetMovementRange()
{
    var _modifier = 1;
    
    if (scr_caravanUpgradeIsOpen("Wheels2"))
        _modifier += 0.25;
    
    if (scr_caravanUpgradeIsOpen("Horses3"))
        _modifier += 0.25;
    
    _modifier += (scr_caravanFollowerPerksModifiersGetValue("caravanRange") / 100);
    return math_round(20 * _modifier);
}
