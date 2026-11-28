event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Hit_Chance", other.stage * 5);
    ds_map_add(other.data, "Bleeding_Chance", other.stage * 5);
    ds_map_add(other.data, "Knockback_Chance", other.stage * 15);
    ds_map_add(other.data, "Immob_Chance", other.stage * 8);
}
