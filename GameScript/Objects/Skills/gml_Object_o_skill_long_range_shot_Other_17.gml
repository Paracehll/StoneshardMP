if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", (0.1 * owner.PRC) + (0.1 * owner.AGL));
    ds_map_replace(data, "Armor_Piercing", (0.1 * owner.STR) + (0.1 * owner.AGL));
    ds_map_replace(data, "Bodypart_Damage", (0.15 * owner.PRC) + (0.15 * owner.AGL));
    ds_map_replace(data, "Confuse_Chance", 60 + (2 * owner.PRC));
    ds_map_replace(data, "Hit_Chance", 0.15 * owner.PRC);
    Bonus_Range = 2;
}

event_inherited();
