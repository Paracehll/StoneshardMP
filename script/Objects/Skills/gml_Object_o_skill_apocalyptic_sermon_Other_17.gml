if (instance_exists(owner))
{
    ds_map_replace(data, "Psionic_Damage", (6 * owner.Magic_Power) / 100);
    ds_map_replace(data, "Unholy_Damage", (6 * owner.Magic_Power) / 100);
    ds_map_replace(data, "Unholy_Damage_Add", (3 * owner.Magic_Power) / 100);
}

event_inherited();
