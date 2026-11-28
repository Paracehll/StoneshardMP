if (main_sound != -4)
{
    if (!audio_is_playing(main_sound))
    {
        music_snd = audio_play_sound(main_sound, 2, 1);
        audio_sound_set_track_position(main_sound, random(audio_sound_length(main_sound)));
    }
}

if (ambience_sound != -4)
{
    if (!audio_is_playing(ambience_sound))
    {
        ambience_snd = audio_play_sound(ambience_sound, 2, 1);
        audio_sound_set_track_position(ambience_sound, random(audio_sound_length(ambience_sound)));
    }
}

alarm[0] = room_speed / 2;
