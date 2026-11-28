if (instance_exists(owner))
{
    scr_skill_summon_get_tile(true);
    
    with (scr_animationCreate(point_x + 13, point_y + 13, 6811, -y + 15, false, true))
        scr_audio_play_at(2368);
    
    with (owner)
    {
        with (scr_guiAnimation(15309, 1, 1, 0))
            scr_set_lt();
        
        scr_audio_play_at(927);
    }
}

event_inherited();
