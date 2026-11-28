if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", math_round(5 + owner.AGL + owner.PRC));
    ds_map_replace(data, "CRT", math_round(0.5 * owner.AGL));
    ds_map_replace(data, "Knockback_Chance", math_round(30 + owner.STR + owner.AGL));
    ds_map_replace(data, "Bodypart_Damage", math_round(5 + owner.PRC + owner.AGL));
    ds_map_replace(data, "Immob_Chance", math_round(30 + (1.5 * owner.STR) + (1.5 * owner.PRC)));
}

event_inherited();
