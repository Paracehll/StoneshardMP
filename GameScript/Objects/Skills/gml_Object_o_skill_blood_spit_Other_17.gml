if (instance_exists(owner))
{
    ds_map_replace(data, "Hit_Chance", 85 + owner.PRC);
    ds_map_replace(data, "Unholy_Damage", (13 * owner.Magic_Power) / 100);
    ds_map_replace(data, "Caustic_Damage", (9 * owner.Magic_Power) / 100);
    ds_map_replace(data, "AoE_Unholy_Damage", (6 * owner.Magic_Power) / 100);
    ds_map_replace(data, "AoE_Poison_Damage", (6 * owner.Magic_Power) / 100);
}

event_inherited();
