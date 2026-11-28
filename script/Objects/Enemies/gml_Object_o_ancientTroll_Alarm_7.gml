if (sprite_index == s_ancienttroll_intro_loop && room != r_test && !ai_is_on)
{
    scr_audio_play_at_loop(2103, 780);
    audio_play_sound(snd_troll_boss_horror_low_drone, 2, 1);
}
