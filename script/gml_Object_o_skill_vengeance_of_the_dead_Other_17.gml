if (instance_exists(owner))
{
    ds_map_replace(data, "Piercing_Damage", 28);
    ds_map_replace(data, "Unholy_Damage", 12);
}

event_inherited();
