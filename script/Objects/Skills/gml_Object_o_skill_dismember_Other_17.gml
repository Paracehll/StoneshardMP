if (instance_exists(owner))
{
    ds_map_replace(data, "Bodypart_Damage", math_round(20 + (3 * owner.PRC)));
    ds_map_replace(data, "Crit_Chance", math_round((0.5 * owner.AGL) + (0.5 * owner.STR)));
    ds_map_replace(data, "HP_Damage", math_round(7.5 + (0.25 * owner.STR)));
    ds_map_replace(data, "Bleeding_Chance", math_round(100 + (2 * owner.PRC)));
    ds_map_replace(data, "Max_HP_Limit", 15 + owner.STR);
}

event_inherited();
