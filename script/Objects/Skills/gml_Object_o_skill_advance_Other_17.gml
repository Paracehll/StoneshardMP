if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", 10 + owner.PRC + owner.AGL);
    ds_map_replace(data, "Armor_Piercing", 5 + (0.5 * owner.AGL) + (0.5 * owner.STR));
    ds_map_replace(data, "Bleed_Debuff", 1.5 * owner.AGL);
    ds_map_replace(data, "Damage_Debuff", owner.PRC);
}

event_inherited();
