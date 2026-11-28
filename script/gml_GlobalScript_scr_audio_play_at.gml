function scr_audio_play_at(arg0, arg1 = 390, arg2 = 52)
{
    if (arg0 != -4)
        return audio_play_sound_at(arg0, x, y, 0, arg2, arg1, 1, 0, 4);
    
    return -4;
}
