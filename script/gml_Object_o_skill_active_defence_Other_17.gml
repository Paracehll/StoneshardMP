if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", math_round(-60 + owner.AGL));
    ds_map_replace(data, "Stagger_Chance", math_round(80 + (2 * owner.PRC)));
    ds_map_replace(data, "Regen_MP", math_round(-5 + owner.WIL));
}

event_inherited();
