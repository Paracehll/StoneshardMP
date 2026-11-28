event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "HP", 2.5 * owner.Vitality);
    ds_map_replace(data, "Regen_MP", 2.5 * owner.WIL);
}
