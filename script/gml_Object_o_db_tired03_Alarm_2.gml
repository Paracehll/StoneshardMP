event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Miscast_Chance", 25);
    ds_map_add(other.data, "FMB", 25);
    ds_map_add(other.data, "MP_Restoration", -50);
    ds_map_add(other.data, "Cooldown_Reduction", 50);
    
    if (is_player())
        scr_random_speech("fatigue");
}
