event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Toxicity_Change", -0.1);
    ds_map_add(other.data, "Pain_Change", 0.1);
    ds_map_add(other.data, "Bleeding_Resistance", -10);
    ds_map_add(other.data, "Immunity_Change", 0.05);
    
    if (scr_instance_in_list(6138, buffs, 0) >= 6)
        scr_steam_achivment("Leechfeast");
}
