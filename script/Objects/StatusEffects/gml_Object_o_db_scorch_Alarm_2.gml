event_inherited();

if (instance_exists(target))
{
    ds_map_replace(data, "Fire_Resistance", -5);
    ds_map_replace(data, "max_hp", -0.05 * target.max_hp);
}
