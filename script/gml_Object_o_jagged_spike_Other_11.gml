if (instance_exists(target))
{
    with (scr_skill_create_impact(target.x, target.y, 14540))
        scr_audio_play_at(choose(698, 296));
}
