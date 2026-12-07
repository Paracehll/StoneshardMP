with (owner)
{
    with (scr_guiAnimation(16609, 1, 1, 0))
        scr_set_lt();
    
    scr_audio_play_at(159);
    
    if (spr == 13169)
        spr = 15136;
    else
        spr = 13846;
    
    sprite_index = spr;
    image_index = 0;
    image_speed = 1;
    is_life = false;
}

event_inherited();
