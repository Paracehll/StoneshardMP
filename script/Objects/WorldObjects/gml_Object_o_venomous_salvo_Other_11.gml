if (instance_exists(target))
{
    with (scr_skill_create_impact(target.x, target.y, 6186))
        scr_audio_play_at(choose(2325, 2291, 223, 575));
}
