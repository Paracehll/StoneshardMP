function scr_intoxication_percent_limits()
{
    var _wildhunt_modifier = 0;
    
    if (instance_exists(o_perk_wild_hunt))
        _wildhunt_modifier = floor(scr_atr("LVL") * 0.33);
    
    return [25 + _wildhunt_modifier, 50 + _wildhunt_modifier, 75 + _wildhunt_modifier];
}

function scr_intoxication_check()
{
    var _percent_limits = scr_intoxication_percent_limits();
    scr_check_condition("Intoxication", 6034, 6036, 6038, 6033, _percent_limits[0], _percent_limits[1], _percent_limits[2]);
}
