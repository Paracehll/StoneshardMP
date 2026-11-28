with (owner)
{
    if (!audio_is_playing(snd_prologue_boss_bestial_charge_2))
        scr_audio_play_at(1935);
    
    scr_skill_set_animation(14268, "dash_start");
    event_perform(ev_other, ev_animation_end);
}
