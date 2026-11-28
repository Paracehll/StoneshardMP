event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(text_map, "Unholy_Damage", math_round((9 * owner.max_hp) / 100));
    ds_map_replace(text_map, "Caustic_Damage", math_round((18 * owner.max_hp) / 100));
}
