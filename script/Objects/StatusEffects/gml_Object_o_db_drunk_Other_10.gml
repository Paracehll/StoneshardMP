if (instance_exists(target))
{
    var _confuse_chance = 0;
    var _nause_chance = 0;
    var _sleep_chance = 0;
    var _hunger = 0;
    
    if (is_player(target))
        _hunger = scr_atr("Hunger");
    
    if (stage == 2)
    {
        _confuse_chance = 1.3 + (0.01 * duration);
    }
    else if (stage == 3)
    {
        _confuse_chance = 7.6 + (0.01 * duration);
        _nause_chance = 0.003 * duration * (1 - (0.02 * _hunger));
    }
    else if (stage == 4)
    {
        _confuse_chance = 12 + (0.01 * duration);
        _nause_chance = 0.005 * duration * (1 - (0.01 * _hunger));
        _sleep_chance = 0.01 * duration;
    }
    
    if (scr_chance_value(_confuse_chance))
    {
        if (!scr_instance_exists_in_list(5930, target.buffs))
            scr_effect_create(5930, choose(2, 3), target, owner);
    }
    
    if (scr_chance_value(_nause_chance))
    {
        if (!scr_instance_exists_in_list(5915, target.buffs))
            scr_effect_create(5915, 1, target, owner);
    }
    
    if (scr_chance_value(_sleep_chance))
    {
        if (!scr_instance_exists_in_list(5925, target.buffs))
            scr_effect_create(5925, irandom_range(10, 16), target, owner);
    }
}

event_inherited();
