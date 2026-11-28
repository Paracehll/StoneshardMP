with (owner)
{
    if (object_index == o_small_troll)
    {
        scr_skill_set_animation(3515, "Clout", 1, 0);
        scr_audio_play_at(680);
        
        with (other)
            alarm[0] = 32;
    }
    else
    {
        scr_skill_set_animation(8329, "Clout", 1, 0);
        scr_audio_play_at(2100);
    }
}

event_inherited();
