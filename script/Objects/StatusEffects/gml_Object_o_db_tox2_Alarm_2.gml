event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "max_hp", -0.1 * max_hp);
    ds_map_add(other.data, "Healing_Received", -30);
    ds_map_add(other.data, "Poison_Resistance", -15);
    ds_map_add(other.data, "Sanity_Change", -0.1);
}
