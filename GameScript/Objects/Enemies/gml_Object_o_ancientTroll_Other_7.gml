image_index = image_number - 1;
image_speed = 0;
is_life = true;
scr_animation_blocker_delete();

switch (animation_state)
{
    case "startAlt":
    case "start":
        if (animation_state == "start")
            instance_create_depth(x, y, 0, o_horseparts);
        
        scr_skill_set_animation(8328, "aIdle", 0, 0);
        image_speed = 1;
        image_index = 0;
        ai_is_on = true;
        scr_camera_reset();
        
        with (o_cutscene_controller)
            event_user(1);
        
        with (o_music_controller)
            event_user(1);
        
        audio_sound_gain(snd_troll_boss_horror_low_drone, 0, 1000);
        
        with (instance_create_depth(x, y, 0, o_audio_stopper))
            snd = 2108;
        
        with (o_cutscene_start_trigger)
            instance_destroy(id, false);
        
        with (o_trollAgroStart)
            instance_destroy(id, false);
        
        alert_snd = -4;
        break;
    
    case "aIdle":
        spr = 8328;
        sprite_index = spr;
        is_life = false;
        image_speed = 1;
        image_index = 0;
        var _snd = scr_random_snd_list(sound_animation_list);
        scr_audio_play_at(_snd);
        break;
    
    case "Shockwawe Start":
        scr_skill_set_animation(8333, "shockwaveLoop", 0, 0);
        break;
    
    case "shockwaveLoop":
        scr_skill_set_animation(8333, "shockwaveLoop", 0, 0);
        break;
    
    case "regenerationStart":
        scr_skill_set_animation(8342, "regenerationLoop", 0, 0);
        break;
    
    case "regenerationLoop":
        scr_skill_set_animation(8342, "regenerationLoop", 0, 0);
        
        if (!instance_exists(o_gui_animation))
        {
            with (scr_guiAnimation_ext(x, y, 8344, 1, 1, 0.3, 16777215, false))
                isBlockActions = false;
        }
        
        break;
    
    case "regenerationEnd":
        scr_skill_set_animation(8328, "aIdle", 0, 0);
        break;
    
    case "rock pickup":
        scr_skill_set_animation(8350, "rock loop", 0, 0);
        break;
    
    case "rock loop":
        scr_skill_set_animation(8350, "rock loop", 0, 0);
        break;
    
    case "rock throw":
        scr_skill_set_animation(8328, "aIdle", 0, 0);
        image_speed = 1;
        
        for (var i = 0; i < array_length(placelist); i += 2)
            ds_grid_set(o_controller.posgrid, grid_x + placelist[i], grid_y + placelist[i + 1], id);
        
        break;
    
    case "Clout":
        scr_skill_set_animation(8328, "aIdle", 0, 0);
        image_speed = 1;
        break;
    
    case "Roar":
        scr_skill_set_animation(8328, "aIdle", 0, 0);
        image_speed = 1;
        break;
    
    case "Shockwawe":
        scr_skill_set_animation(8328, "aIdle", 0, 0);
        image_speed = 1;
        
        for (var i = 0; i < array_length(placelist); i += 2)
            ds_grid_set(o_controller.posgrid, grid_x + placelist[i], grid_y + placelist[i + 1], id);
        
        break;
    
    case "idleLoop":
        spr = 8331;
        sprite_index = spr;
        is_life = false;
        image_speed = 1;
        image_index = 0;
        break;
}
