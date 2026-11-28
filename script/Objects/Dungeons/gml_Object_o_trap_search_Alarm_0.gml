with (o_player)
{
    audio_play_sound(snd_skill_search, 4, 0);
    scr_trap_find(false);
    instance_create_depth(x, y + 5, depth + 20, o_search_effect);
    
    with (o_pass_skill_trailblazer)
        event_user(3);
    
    scr_stop_player();
}

instance_destroy();
