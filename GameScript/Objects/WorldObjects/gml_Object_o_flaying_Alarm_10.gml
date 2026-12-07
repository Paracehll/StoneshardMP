isActivate = true;

with (owner)
{
    with (scr_guiAnimation(95, 1, 1, 0))
        scr_set_lt();
    
    scr_audio_play_at(976);
}

with (target)
{
    diss = 80;
    scr_unitInterractImpact();
}

event_inherited();
