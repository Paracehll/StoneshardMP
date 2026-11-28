function scr_npc_animation_sound(arg0, arg1 = 130)
{
    if (ds_list_size(arg0) && image_speed > 0 && image_number > 2)
    {
        var sound = scr_random_snd_list(arg0);
        
        if (instance_exists(move_target))
        {
            if (move_target.set_sound_distance)
                arg1 = move_target.set_sound_distance * 26;
            
            if (!move_target.check_sound_repeat || !audio_is_playing(work_sound))
                work_sound = scr_audio_play_at(sound, arg1);
        }
    }
}
