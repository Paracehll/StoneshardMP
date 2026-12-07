if (instance_exists(owner))
{
    if (owner.target == id && owner.image_speed > 0)
    {
        var _distance = set_sound_distance ? set_sound_distance : 5;
        var sound = scr_random_snd_list(work_sound_list);
        work_sound = scr_audio_play_at(sound, _distance * 26);
    }
}
