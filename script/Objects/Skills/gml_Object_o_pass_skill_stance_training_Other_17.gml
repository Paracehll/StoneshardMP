event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(text_map, "HP", 0.5 * owner.Vitality);
    ds_map_replace(text_map, "Regen_MP", 5 + owner.WIL);
}
