event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(text_map, "Caustic_Damage", 2);
    ds_map_replace(text_map, "Poison_Damage", 1);
}
