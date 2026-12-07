event_inherited();

if (!is_load)
{
    with (owner)
    {
        with (scr_guiAnimation_ext(x, y, 1142))
        {
            block_disable_frame = image_number;
            scr_audio_play_at(774);
        }
    }
    
    scr_skill_set_alarm(5, 30, id, 0, owner);
}
