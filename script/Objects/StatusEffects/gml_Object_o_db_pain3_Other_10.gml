turn_count++;

if (turn_count == 4)
{
    turn_count = 0;
    var real_max_hp = target.max_hp;
    hp_decr -= (real_max_hp * 0.01);
    ds_map_replace(data, "max_hp", hp_decr);
    
    if (scr_actionsLogVisible(target))
        scr_actionsLog("painDamage", [scr_actionsLogGetName(target)]);
}

if (scr_chance_value(10))
    scr_effect_create(5930, 3, target, target);
