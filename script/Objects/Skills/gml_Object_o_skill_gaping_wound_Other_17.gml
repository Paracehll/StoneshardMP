if (instance_exists(owner))
{
    ds_map_replace(data, "Weapon_Damage", owner.Weapon_Damage);
    ds_map_replace(data, "Armor_Piercing", owner.AGL + owner.STR);
    ds_map_replace(data, "Bleeding_Chance", 30 + (2 * owner.PRC));
    ds_map_replace(data, "Bleed_Debuff", 40 + owner.PRC);
}

event_inherited();
