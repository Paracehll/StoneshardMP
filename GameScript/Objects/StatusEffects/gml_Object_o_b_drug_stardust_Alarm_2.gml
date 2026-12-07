event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Magic_Power", 25);
    ds_map_add(other.data, "Miscast_Chance", -25);
    ds_map_add(other.data, "Magic_Resistance", 15);
    ds_map_add(other.data, "Bonus_Range", 10);
    ds_map_add(other.data, "Sanity_Change", -0.05);
}
