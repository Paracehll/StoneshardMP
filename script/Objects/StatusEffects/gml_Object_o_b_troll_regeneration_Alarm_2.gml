event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Damage_Received", -75);
    ds_map_add(other.data, "Fortitude", 30);
    scr_skill_set_animation(8340, "regenerationStart", 1, 0);
    scr_audio_play_at_loop(2126, 780);
}
