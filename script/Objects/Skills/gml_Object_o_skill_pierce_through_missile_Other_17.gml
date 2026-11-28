if (instance_exists(owner))
{
    ds_map_replace(data, "Bleeding_Chance", 10 + (2 * owner.AGL));
    ds_map_replace(data, "Armor_Piercing", 1.5 * owner.PRC);
    ds_map_replace(data, "Daze_Chance", 20 + owner.STR + owner.PRC);
    ds_map_replace(data, "Weapon_Damage", -40 + owner.AGL);
    ds_map_replace(data, "PRR", -owner.STR);
    ds_map_replace(data, "FMB", (0.5 * owner.PRC) + (0.5 * owner.AGL));
}

event_inherited();
