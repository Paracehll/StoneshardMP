event_inherited();

if (is_data_exist)
{
    with (target)
    {
        __dsDebuggerMapClear(other.data);
        ds_map_add(other.data, "Mainhand_Efficiency", other.stage * 4);
        ds_map_add(other.data, "Offhand_Efficiency", other.stage * 4);
        ds_map_add(other.data, "Hit_Chance", other.stage * 3);
        ds_map_add(other.data, "FMB", -other.stage * 3);
    }
}
