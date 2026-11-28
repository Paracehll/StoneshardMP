if (instance_exists(owner))
{
    ds_map_replace(data, "Arcane_Damage", 12);
    ds_map_replace(data, "Sacred_Damage", 12);
    ds_map_replace(data, "Unholy_Damage", 12);
}

event_inherited();
