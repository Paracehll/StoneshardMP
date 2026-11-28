event_inherited();

if (!audio_is_playing(idle_sound))
{
    var _snd = scr_random_snd_list(sound_animation_list);
    idle_sound = scr_audio_play_at(_snd);
}
