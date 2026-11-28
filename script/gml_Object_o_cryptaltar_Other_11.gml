if (!is_execute)
{
    scr_actionsLog("altarDestroy", [scr_actionsLogGetName(5376)]);
    is_execute = true;
    sprite_index = s_cryptaltar_broke;
    image_speed = 0.6;
    
    with (o_enemy)
    {
        if (scr_chance_value(100))
            scr_effect_create(choose(5940, 5929, 5930), 240, id, id);
    }
    
    with (o_player)
    {
        repeat (irandom_range(2, 3))
            scr_create_ghost_placefree(100);
    }
    
    audio_play_sound(snd_skull_altar_destroy_st, 2, 0);
    scr_animation_blocker_create();
}
