event_inherited();

if (instance_exists(target))
{
    ds_map_replace(data, "Magic_Power", 15);
    ds_map_replace(data, "Arcane_Damage", owner.WIL * 0.1);
    ds_map_replace(data, "Bonus_Range", 10);
}
