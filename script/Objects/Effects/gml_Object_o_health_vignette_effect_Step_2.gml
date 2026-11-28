if (!audio_is_playing(snd))
{
    snd = audio_play_sound(sound_breath, 4, 1);
    audio_sound_gain(snd, 0, 0);
}

if (instance_exists(o_player))
{
    with (o_player)
    {
        other.HP = max(0, HP / math_round((max_hp * Health_Threshold) / 100));
        other.comaExists = scr_instance_exists_in_list(5921) || scr_instance_exists_in_list(5925) || scr_instance_exists_in_list(5916);
        other.stunExists = scr_instance_exists_in_list(5918);
        other.debuffsExist = other.comaExists || scr_instance_exists_in_list(6042) || scr_instance_exists_in_list(6038);
    }
    
    if (other.comaExists || other.stunExists)
    {
        with (o_floor_target)
            cursor = 2132;
    }
}
else
{
    HP = 0;
    debuffsExist = false;
    audio_stop_sound(snd);
}
