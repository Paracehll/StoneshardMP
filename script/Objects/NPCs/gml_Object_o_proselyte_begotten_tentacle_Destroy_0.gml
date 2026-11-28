event_inherited();

if (is_full_destroy && create_unit)
{
    with (scr_enemy_summon(x, y, 3824, 17031, id, 0.01, false))
        create_snd = 2466;
}
else
{
    with (scr_animationCreate(x, y, 16176))
        scr_audio_play_at(601);
}
