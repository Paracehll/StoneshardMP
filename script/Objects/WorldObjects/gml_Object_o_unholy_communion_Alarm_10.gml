target = scr_skill_reflection(target);

with (owner)
{
    with (scr_guiAnimation(622, 1, 1, 0))
    {
        scr_set_lt();
        scr_audio_play_at(621);
    }
}

event_inherited();
