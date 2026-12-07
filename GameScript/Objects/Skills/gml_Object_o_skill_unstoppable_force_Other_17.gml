if (instance_exists(owner))
{
    ds_map_replace(data, "Knockback_Chance", math_round(50 + (2 * owner.STR)));
    ds_map_replace(data, "Armor_Damage", math_round(30 + (3 * owner.PRC)));
}

event_inherited();
