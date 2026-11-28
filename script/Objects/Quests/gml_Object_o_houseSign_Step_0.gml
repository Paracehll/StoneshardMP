if (swing)
{
    var _waving = 0.05 * sin(current_time / 400);
    image_yscale = 0.95 + _waving;
    y = ystart + _waving;
    
    if (image_yscale <= 0.901)
        scr_audio_play_at(choose(2528, 377), 104);
}
