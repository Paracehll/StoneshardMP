function scr_audio_play_at_loop(arg0, arg1 = 312, arg2 = 26)
{
    if (arg0 != -4)
        return audio_play_sound_at(arg0, x, y, 0, arg2, arg1, 1, 1, 4);
    
    return -4;
}
