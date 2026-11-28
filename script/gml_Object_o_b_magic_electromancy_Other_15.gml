event_inherited();

if (instance_exists(target))
{
    ds_map_replace(data, "Shock_Damage", owner.WIL * 0.2);
    ds_map_replace(data, "Electromantic_Power", 15);
    ds_map_replace(data, "FMB", -4);
    ds_map_replace(data, "Miscast_Chance", -4);
}
