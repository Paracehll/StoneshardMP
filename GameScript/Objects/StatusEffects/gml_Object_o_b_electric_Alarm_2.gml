event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Shock_Damage", 0.15 * scr_inv_param("DMG"));
}
