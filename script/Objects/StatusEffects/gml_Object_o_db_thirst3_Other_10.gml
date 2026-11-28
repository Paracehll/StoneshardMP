if (!instance_exists(target))
    exit;

turn_count++;

if (turn_count == 2)
{
    turn_count = 0;
    hp_decr -= (target.max_hp * 0.01);
    ds_map_replace(data, "max_hp", hp_decr);
    scr_actionsLog("thirstDamage", [scr_actionsLogGetName(target)]);
}
