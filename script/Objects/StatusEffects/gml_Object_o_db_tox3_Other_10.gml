if (!instance_exists(target))
    exit;

if (scr_chance_value(1 - (0.04 * scr_atr("Hunger"))))
{
    scr_effect_create(5915, 1, target, target);
}
else if (scr_chance_value(5))
{
    if (!scr_instance_exists_in_list(5930, target.buffs))
        scr_effect_create(5930, 5);
}

turn_count++;

if (turn_count == 2)
{
    turn_count = 0;
    hp_decr -= (target.max_hp * 0.01);
    ds_map_replace(data, "max_hp", hp_decr);
    scr_actionsLog("toxicDamage", [scr_actionsLogGetName(target)]);
}
