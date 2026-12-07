if (instance_exists(owner))
{
    ds_map_replace(data, "Crit_Chance", math_round((0.5 * owner.AGL) + (0.5 * owner.STR)));
    ds_map_replace(data, "Weapon_Damage", math_round(25 + owner.PRC));
}

event_inherited();
