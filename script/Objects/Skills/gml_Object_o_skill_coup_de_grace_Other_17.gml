if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", 1 + ((0.025 * owner.AGL) + (0.025 * owner.PRC)));
    ds_map_replace(data, "Armor_Piercing", 2 * owner.STR);
    ds_map_replace(data, "Bodypart_Damage", 2 * owner.PRC);
}

event_inherited();
