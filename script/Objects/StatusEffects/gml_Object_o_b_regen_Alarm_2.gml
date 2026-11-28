event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    scr_restore_hp(id, 0.05 * max_hp, scr_actionsLogGetName(other.id));
    ds_map_add(other.data, "Health_Restoration", 100);
}
