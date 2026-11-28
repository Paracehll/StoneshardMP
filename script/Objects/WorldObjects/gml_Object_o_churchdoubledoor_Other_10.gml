if (!instance_exists(o_vampire_archont_beast))
{
    if (image_index == 0)
    {
        if (!audio_is_playing(sound_open))
            audio_play_sound(sound_open, 1, 0);
        
        image_speed = 1;
        is_execute = true;
        scr_mp_clear_tiles(id);
        placelist = [3, 0];
        
        with (o_churchbglayer)
            is_execute = true;
        
        mask_index = s_empty;
        scr_global_turn();
    }
}
