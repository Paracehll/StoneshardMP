event_inherited();

if (instance_exists(target))
{
    ds_map_replace(data, "Geomantic_Power", 15);
    ds_map_replace(data, "Damage_Received", -10);
    ds_map_replace(data, "Damage_Returned", 10);
    ds_map_replace(data, "Backfire_Damage_Change", -5);
}
