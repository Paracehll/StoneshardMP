if (instance_exists(owner))
{
    ds_map_replace(data, "Unholy_Damage", 3);
    ds_map_replace(data, "Caustic_Damage", 3);
}

event_inherited();
