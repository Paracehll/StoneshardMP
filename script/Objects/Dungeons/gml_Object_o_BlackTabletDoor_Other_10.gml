var _key = 1902;

if (instance_exists(_key))
{
    if (image_index == 0)
    {
        scr_animation_blocker_create();
        scr_audio_play_at(sound_open);
        image_speed = 1;
        is_execute = true;
        scr_mp_clear_tiles(id);
        placelist = [3, 0];
        mask_index = s_empty;
        scr_allturn();
    }
    
    with (_key)
        instance_destroy();
}
else
{
    scr_random_speech("doorQuestRC", 100, 5376, true);
}
