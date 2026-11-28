event_inherited();

with (owner)
{
    if (animation_state != "Swingaround")
    {
        scr_skill_set_animation(6131, "Swingaround", 1, 0);
        scr_audio_play_at(246);
    }
}
