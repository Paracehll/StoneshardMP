event_inherited();

if (state == "idle" && !is_life)
{
    if (visible)
    {
        if (!sound_animation_playing && ds_list_size(sound_animation_list) > 0)
        {
            var snd = scr_random_snd_list(sound_animation_list);
            
            if (!audio_is_playing(snd))
                idle_sound = scr_audio_play_at(snd);
            
            sound_animation_playing = true;
        }
    }
}
