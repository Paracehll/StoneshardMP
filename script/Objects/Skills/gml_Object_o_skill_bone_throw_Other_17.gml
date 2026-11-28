if (instance_exists(owner))
{
    ds_map_replace(data, "Hit_Chance", 65 + owner.AGL + owner.PRC);
    ds_map_replace(data, "Armor_Piercing", 3 * owner.PRC);
    ds_map_replace(data, "Daze_Chance", 10 + owner.AGL + owner.PRC);
    ds_map_replace(data, "Bleed_Chance", 10 + owner.STR + owner.PRC);
    ds_map_replace(data, "Piercing_Damage", 0.5 * owner.STR);
    ds_map_replace(data, "Poison_Damage", (4 * owner.Magic_Power) / 100);
    ds_map_replace(data, "Unholy_Damage", (4 * owner.Magic_Power) / 100);
    ds_map_replace(data, "Armor_Piercing", 3 * owner.PRC);
}

event_inherited();
