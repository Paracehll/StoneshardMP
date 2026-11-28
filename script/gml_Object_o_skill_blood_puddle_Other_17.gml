if (instance_exists(owner))
{
    ds_map_replace(data, "Unholy_Damage", 13);
    ds_map_replace(data, "Caustic_Damage", 13);
}

event_inherited();
