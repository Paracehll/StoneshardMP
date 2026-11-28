if (!is_execute)
{
    sprite_index = s_cryptgrimoire_broke;
    image_index = 0;
    image_speed = 1;
    mask_index = s_empty;
    scr_set_lt();
    scr_animation_blocker_create();
    scr_notify("Delete_Stuff");
    scr_allturn();
    scr_actionsLog("folioDestroy", [scr_actionsLogGetName(5376)]);
    ds_map_replace(data, "is_quest_item", true);
    scr_psy_change("SanitySituational", -3, "cryptgrimoire");
    
    if (scr_chance_value(50))
    {
        with (instance_create_depth(x, y - 6.5, 0, o_cursebirth))
            point = 5376;
    }
    
    audio_play_sound(snd_grimoir_touch_st, 2, 0);
    
    if (sound_id != -4)
        audio_sound_gain(sound_id, 0, 1500);
    
    is_execute = true;
}
