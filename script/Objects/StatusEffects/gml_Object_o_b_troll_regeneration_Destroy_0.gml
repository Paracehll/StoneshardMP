event_inherited();

with (target)
{
    ds_list_delete(lock_turn, 0);
    ds_list_delete(lock_spells, 0);
    ds_list_delete(lock_skills, 0);
    ds_list_delete(lock_attack, 0);
    scr_skill_set_animation(8343, "regenerationEnd", 1, 0);
    audio_stop_sound(snd_troll_boss_troll_regeneration_loop);
}
