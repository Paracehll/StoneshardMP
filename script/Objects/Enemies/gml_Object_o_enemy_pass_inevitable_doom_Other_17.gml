event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(text_map, "Unholy_Damage", (6 * owner.Magic_Power) / 100);
    ds_map_replace(text_map, "Caustic_Damage", (6 * owner.Magic_Power) / 100);
}
