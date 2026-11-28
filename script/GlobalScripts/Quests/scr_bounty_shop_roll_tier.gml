function scr_bounty_shop_roll_tier()
{
    var _level = clamp(round(argument[0]), 1, 4);
    var _rank = (argument_count > 1) ? clamp(round(argument[1]), 0, 7) : 0;
    var _base_tier = min(_level + 1, 5);
    var _roll = random(1);
    var _upgrade_chance = gml_Script_scr_bounty_get_chance(min(10 + (_rank * 8), 66) / 100);
    var _second_upgrade_chance = gml_Script_scr_bounty_get_chance(max(0, (_rank - 3) * 4) / 100);
    var _tier = _base_tier;
    
    if (_roll < _second_upgrade_chance)
        _tier += 2;
    else if (_roll < _upgrade_chance)
        _tier += 1;
    
    return clamp(_tier, _base_tier, 5);
}
