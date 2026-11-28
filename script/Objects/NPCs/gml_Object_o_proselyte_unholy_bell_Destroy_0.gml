if (is_full_destroy)
{
    with (scr_animationCreate(x, y, sprite_get_index("s_blasphemousmass_bell0" + string(option) + "_end"), depth, true))
        scr_audio_play_at(148);
    
    is_full_destroy = false;
}

event_inherited();
