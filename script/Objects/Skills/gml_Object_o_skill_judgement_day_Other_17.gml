if (instance_exists(owner))
{
    ds_map_replace(data, "Unholy_Damage", (13 * owner.Magic_Power) / 100);
    ds_map_replace(data, "Unholy_Damage_Debuff", (9 * owner.Magic_Power) / 100);
}

event_inherited();
