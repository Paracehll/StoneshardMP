if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", 5 + (1.5 * owner.STR));
    ds_map_replace(data, "Armor_Piercing", 5 + owner.STR + owner.AGL);
    ds_map_replace(data, "Armor_Damage", 20 + (3 * owner.PRC));
    ds_map_replace(data, "Weapon_Damage_Add", 5 + (0.5 * owner.PRC) + (0.5 * owner.AGL));
    ds_map_replace(data, "Block_Debuff", -2 * owner.AGL);
    ds_map_replace(data, "Block_Power_Debuff", -2 * owner.STR);
}

event_inherited();
