function scr_caravanSettingsGetCooldownTime(arg0)
{
    var _modifier = 1;
    
    if (scr_caravanUpgradeIsOpen("Wheels3"))
        _modifier -= 0.33;
    
    if (scr_caravanUpgradeIsOpen("Horses3"))
        _modifier -= 0.33;
    
    return math_round(min((1 * arg0) + (4 * (1 + (0.33 * ds_list_size(global.caravanFollowersList)))), 24) * _modifier);
}
