with (owner)
{
    scr_skill_set_animation(1884, "vengenceEnd", 1);
    scr_set_lt();
    
    with (o_vengeance_of_the_dead_grounds)
        alarm[0] = 30;
    
    audio_stop_sound(snd_manticore_vengeanceofthedead_loop);
    
    if (!audio_is_playing(snd_manticore_vengeanceofthedead))
        scr_audio_play_at(2394, 780);
}

alarm[1] = 20;
