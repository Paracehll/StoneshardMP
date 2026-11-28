if (place_meeting(x, y, o_player) && !scr_is_cutscene())
{
    if (scr_random_speech(voice_tag, 100, 5376, true))
        scr_stop_player();
    
    instance_destroy();
}
