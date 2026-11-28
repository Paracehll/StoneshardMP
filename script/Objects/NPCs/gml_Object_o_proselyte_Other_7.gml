event_inherited();

if (!audio_is_playing(idle_sound) && audio_emitter_exists(sound_emitter))
{
    var _snd = scr_random_snd_list(sound_animation_list);
    
    if (_snd != -4)
        idle_sound = audio_play_sound_on(sound_emitter, _snd, 1, 4);
}
