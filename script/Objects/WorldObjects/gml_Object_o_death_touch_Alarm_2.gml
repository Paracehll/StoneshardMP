target = scr_skill_reflection(target);

with (target)
{
    with (scr_guiAnimation(1627, 1, 1, 0))
    {
        scr_audio_play_at(1805);
        scr_set_lt();
    }
}

with (owner)
    diss = -200 - random(50);
