if (is_execute && !is_lock)
{
    sprite_index = s_manticorecavedoor_close;
    image_index = 0;
    image_speed = 1;
    mask_index = s_empty;
    is_lock = true;
    audio_play_sound(snd_manticorecavedoor_close, 1, 0);
    scr_animation_blocker_create();
}
