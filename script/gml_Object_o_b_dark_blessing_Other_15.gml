event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Lifesteal", 6 * other.stage);
    ds_map_add(other.data, "Manasteal", 6 * other.stage);
    ds_map_add(other.data, "Damage_Received", -6 * other.stage);
}
