isActivate = true;

with (owner)
{
    scr_guiAnimation_ext(x, y, 352);
    scr_audio_play_at(264);
}

with (target)
{
    diss = 80;
    scr_unitInterractImpact();
    inside_particles = 5765;
    scr_audio_play_at(2254);
}

event_inherited();
