if (is_activate)
{
    if (is_cancel)
        audio_play_sound(cancel_snd, 3, 0);
    
    with (o_player)
        lock_movement = false;
    
    is_activate = false;
    global.skill_activate = false;
    
    with (o_skill_aoe_zone)
    {
        if (is_player(main_owner))
            instance_destroy();
    }
    
    with (o_aoe_range)
        instance_destroy();
    
    with (o_skill_tile_indicator)
        instance_destroy();
    
    with (o_startcast_loop)
        state = "cancel";
    
    scr_escapeButtonListRemove();
}

target = -4;
