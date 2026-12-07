if (instance_exists(owner))
{
    ds_map_replace(data, "Stagger_Chance", 40 + (2 * owner.STR));
    ds_map_replace(data, "Crit_Chance", 5 + (0.5 * owner.AGL) + (0.5 * owner.PRC));
}

event_inherited();
