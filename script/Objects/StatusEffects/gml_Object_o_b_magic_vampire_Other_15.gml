event_inherited();

if (instance_exists(target))
{
    ds_map_replace(data, "Unholy_Damage", owner.WIL * 0.2);
    ds_map_replace(data, "Magic_Power", 20);
    ds_map_replace(data, "Lifesteal", 10);
}
