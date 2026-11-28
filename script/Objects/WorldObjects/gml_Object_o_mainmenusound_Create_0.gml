music_snd = -4;
ambience_snd = -4;

if (global.credits_music != -4)
    audio_stop_sound(global.credits_music);

audio_group_set_gain(3, global.gain_ambience, 0);
audio_group_set_gain(1, global.gain_music, 0);

if (!audio_is_playing(snd_main_theme) && !audio_is_playing(snd_prologue_menu_theme))
{
    if (room == r_credits)
    {
        alarm[0] = room_speed;
    }
    else if (global.mainMenuRoom == 6)
    {
        music_snd = audio_play_sound(snd_main_theme, 2, 1);
        audio_sound_gain(music_snd, 0, 0);
        audio_sound_gain(music_snd, 1, 1000);
    }
    else
    {
        music_snd = audio_play_sound(snd_prologue_menu_theme, 2, 1);
        audio_sound_gain(music_snd, 0, 0);
        audio_sound_gain(music_snd, 1, 1000);
        ambience_snd = audio_play_sound(snd_prologue_menu_ambience, 2, 1);
        audio_sound_gain(ambience_snd, 0, 0);
        audio_sound_gain(ambience_snd, 1, 5000);
    }
}
