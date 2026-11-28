event_inherited();

with (owner)
{
    if (!audio_is_playing(snd_ritual_ambience) && other.stage == 1)
        other.ritual_snd = scr_audio_play_at_loop(43, 1300);
}
