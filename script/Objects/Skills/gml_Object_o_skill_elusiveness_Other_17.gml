event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "EVS", 0.4 * owner.PRC);
    ds_map_replace(data, "Damage_Received", -(0.2 * owner.Vitality));
    ds_map_replace(data, "FMB", 0.5 * owner.AGL);
}
