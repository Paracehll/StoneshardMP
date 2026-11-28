isActivate = true;

with (owner)
{
    scr_guiAnimation_ext(x, y, 9647);
    scr_audio_play_at(2159);
}

with (target)
{
    diss = 80;
    scr_unitInterractImpact();
    inside_particles = 5765;
}

event_inherited();
