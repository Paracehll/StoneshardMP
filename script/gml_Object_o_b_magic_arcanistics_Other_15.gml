event_inherited();

if (instance_exists(target))
{
    ds_map_replace(data, "Arcane_Damage", owner.WIL * 0.2);
    ds_map_replace(data, "Arcanistic_Power", 15);
    ds_map_replace(data, "Abilities_Energy_Cost", -7);
}
