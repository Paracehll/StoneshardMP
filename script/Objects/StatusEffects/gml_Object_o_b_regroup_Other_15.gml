event_inherited();

if (is_data_exist)
{
    with (target)
    {
        __dsDebuggerMapClear(other.data);
        ds_map_add(other.data, "Block_Power", other.stage * 5);
        ds_map_add(other.data, "PRR", other.stage * 5);
        ds_map_add(other.data, "CTA", other.stage * 5);
        ds_map_add(other.data, "Block_Recovery", other.stage * 15);
    }
}
