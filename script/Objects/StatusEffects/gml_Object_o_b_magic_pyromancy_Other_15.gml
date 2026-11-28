event_inherited();

if (instance_exists(target))
{
    ds_map_replace(data, "Fire_Damage", owner.WIL * 0.2);
    ds_map_replace(data, "Pyromantic_Power", 15);
    ds_map_replace(data, "CRT", 3);
    ds_map_replace(data, "Miracle_Chance", 3);
}
