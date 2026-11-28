if (instance_exists(owner))
{
    ds_map_replace(data, "Unholy_Damage", (9 * owner.Magic_Power) / 100);
    ds_map_replace(data, "Unholy_Damage_Add", (3 * owner.Magic_Power) / 100);
}

event_inherited();
