if (instance_exists(owner))
{
    ds_map_replace(data, "Caustic_Damage", 6);
    ds_map_replace(data, "Unholy_Damage", 6);
}

event_inherited();
