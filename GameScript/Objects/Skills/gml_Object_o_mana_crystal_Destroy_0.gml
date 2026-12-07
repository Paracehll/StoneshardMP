if (is_full_destroy && visible)
{
    scr_animationCreate(x, y, corpse_sprite, depth, true, true);
    scr_arcane_particles_spawn(15);
    scr_audio_play_at((corpse_sprite == 1540) ? 2573 : 2348);
}

event_inherited();
