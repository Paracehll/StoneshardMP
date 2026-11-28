if (animation_state == "jumpstart")
{
    scr_skill_set_animation(13470, "jumploop", 0, 0);
    
    with (o_leap_forward)
    {
        with (owner)
            scr_change_coordinat(other.target.x, other.target.y);
        
        alarm[1] = 15;
    }
}

if (animation_state == "jumpend")
{
    scr_skill_set_animation(7159, "aIdle", 0, 0);
    scr_animation_blocker_delete();
}

if (sprite_index == s_crawlerbroodmother)
{
    if (audio_is_playing(idle_sound))
    {
        var _snd = scr_random_snd_list(sound_animation_list);
        idle_sound = scr_audio_play_at(_snd);
    }
}
