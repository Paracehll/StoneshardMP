event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Health_Restoration", -5);
    ds_map_add(other.data, "MP_Restoration", -10);
    ds_map_add(other.data, "Healing_Received", -25);
    ds_map_add(other.data, "Poison_Damage", 0.05 * DMG);
}
