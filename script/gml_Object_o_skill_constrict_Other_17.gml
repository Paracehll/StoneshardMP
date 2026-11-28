if (instance_exists(owner))
{
    ds_map_replace(data, "Crushing_Damage", 6);
    ds_map_replace(data, "Piercing_Damage", 3);
    ds_map_replace(data, "Unholy_Damage", (3 * owner.Magic_Power) / 100);
}

event_inherited();
