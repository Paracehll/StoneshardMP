target = scr_skill_reflection(target);

with (owner)
{
    with (scr_guiAnimation(9416, 1, 1, 0))
    {
        scr_set_lt();
        scr_audio_play_at(12);
    }
}

event_inherited();
