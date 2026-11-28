if (is_execute && is_lock)
{
    sprite_index = s_manticorecavedoor_open;
    image_index = 0;
    image_speed = 1;
    mask_index = s_empty;
    is_lock = false;
    audio_play_sound(snd_manticorecavedoor_open, 1, 0);
    scr_animation_blocker_create();
}
