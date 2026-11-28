event_inherited();
event_user(5);

if (buff_snd == -4 || !audio_is_playing(buff_snd))
{
    with (target)
    {
        if (audio_emitter_exists(sound_emitter))
            other.buff_snd = audio_play_sound_on(sound_emitter, snd_skill_resonance_loop, 1, 3);
    }
}
