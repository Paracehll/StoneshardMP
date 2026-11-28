if (instance_exists(owner) && instance_exists(target))
{
    with (owner)
    {
        scr_skill_set_animation(13265, "jumpstart", 0, 0);
        scr_skill_set_value("Lay_the_Eggs", "KD", 0);
        scr_audio_play_at(571);
    }
}
