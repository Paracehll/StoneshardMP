event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Healing_Received", -50);
    ds_map_add(other.data, "FMB", 30);
    ds_map_add(other.data, "Miscast_Chance", 30);
    ds_map_add(other.data, "Hit_Chance", -10);
    ds_map_add(other.data, "Sanity_Change", -0.1);
    ds_map_add(other.data, "Morale_Change", -0.2);
    
    if (is_player())
        scr_random_speech("pain");
}
