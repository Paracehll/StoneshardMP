if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", math_round(owner.AGL + owner.PRC));
    ds_map_replace(data, "Bleeding_Chance", math_round(55 + (2 * owner.STR)));
    ds_map_replace(data, "Regen_MP", math_round(-5 + owner.WIL));
}

event_inherited();
