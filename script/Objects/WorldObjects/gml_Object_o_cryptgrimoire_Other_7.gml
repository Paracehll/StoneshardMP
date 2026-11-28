if (sprite_index == s_cryptgrimoire_broke)
{
    image_index = image_number - 1;
    image_speed = 0;
    scr_animation_blocker_delete();
    
    if (sound_id != -4)
    {
        audio_stop_sound(sound_id);
        sound_id = -4;
    }
    
    event_user(5);
}
