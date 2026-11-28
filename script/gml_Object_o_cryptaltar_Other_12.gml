if (instance_exists(o_player))
{
    if (!is_execute)
    {
        diss = 200;
        scr_actionsLog("altarRitual", [scr_actionsLogGetName(5376)]);
        target = 5376;
        scr_audio_play_at_loop(1714);
        audio_play_sound(snd_skull_altar_ritual_initiated_st, 2, 0);
        is_execute = true;
        is_ritual = true;
        scr_animation_blocker_create();
        scr_light_constructor(x, y, 0, 5290, 65535, 0);
        image_speed = 0.6;
        
        if (scr_chance_value(100))
        {
            is_ritual = true;
            alarm[1] = room_speed * 1.4;
        }
    }
}
