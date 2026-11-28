event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Hit_Chance", 40 + owner.PRC);
    ds_map_add(data, "Range", 1);
}
