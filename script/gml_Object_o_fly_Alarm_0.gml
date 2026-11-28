if (!audio_is_playing(snd))
{
    var _can_play = true;
    var _id = id;
    
    with (o_fly)
    {
        if (id != _id && audio_is_playing(snd) && point_distance(x, y, other.x, other.y) <= 64)
        {
            _can_play = false;
            break;
        }
    }
    
    if (_can_play)
    {
        snd = scr_audio_play_at_loop(751, 156);
        
        if (room == r_p_CorruptedChurch)
            audio_sound_gain(snd, 0.8, 0);
    }
}
