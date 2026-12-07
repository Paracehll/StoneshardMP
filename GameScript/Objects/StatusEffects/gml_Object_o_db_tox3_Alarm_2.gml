event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "max_hp", -0.25 * max_hp);
    ds_map_add(other.data, "Healing_Received", -50);
    ds_map_add(other.data, "Poison_Resistance", -30);
    ds_map_add(other.data, "Sanity_Change", -0.25);
    
    if (is_player())
        scr_random_speech("intoxication");
}
