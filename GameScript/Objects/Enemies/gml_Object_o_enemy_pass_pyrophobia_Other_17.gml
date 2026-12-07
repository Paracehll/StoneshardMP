event_inherited();

if (data != -4)
{
    __dsDebuggerMapClear(data);
    
    if (is_activate)
    {
        ds_map_add(data, "FMB", 10);
        ds_map_add(data, "Hit_Chance", -10);
    }
}
