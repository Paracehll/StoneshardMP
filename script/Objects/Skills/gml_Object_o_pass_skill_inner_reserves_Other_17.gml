event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(text_map, "Regen_MP", math_round(10 + owner.WIL));
    ds_map_replace(text_map, "CD", math_round(25 - (0.5 * owner.Vitality)));
}
