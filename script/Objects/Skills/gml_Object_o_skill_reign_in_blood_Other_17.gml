if (instance_exists(owner))
{
    ds_map_replace(data, "Bleeding_Chance", math_round(40 + owner.PRC + owner.STR));
    ds_map_replace(data, "MP_Restore", math_round(0.5 * owner.WIL));
    ds_map_replace(data, "Bodypart_Damage", math_round((2 * owner.AGL) + (2 * owner.PRC)));
    ds_map_replace(data, "Knockback_Chance", math_round(40 + (2 * owner.STR)));
}

event_inherited();
