if (!is_work)
    exit;

if (instance_exists(target_1) && instance_exists(target_2))
{
    if (target_1.image_yscale != 0 && target_2.image_yscale != 0 && !target_1.is_life && !target_2.is_life && scr_tile_distance_native(id, target_1) <= 2 && scr_tile_distance_native(id, target_2) <= 2)
    {
        image_speed = 1;
        visible = true;
        
        with (target_1)
            image_speed = 1;
        
        with (target_2)
            image_speed = 1;
        
        if (!audio_is_playing(snd1) && target_1_snd)
        {
            snd1 = scr_audio_play_at_loop(target_1_snd);
            snd2 = scr_audio_play_at_loop(target_2_snd);
        }
    }
    else
    {
        image_speed = 0;
        image_index = 0;
        visible = false;
        
        if (audio_is_playing(snd1))
        {
            audio_stop_sound(snd1);
            audio_stop_sound(snd2);
        }
        
        if (scr_tile_distance_native(id, target_1) <= 2)
        {
            with (target_1)
            {
                image_speed = 0;
                image_index = 0;
            }
            
            with (target_2)
            {
                image_speed = 0;
                image_index = 0;
            }
        }
    }
}
