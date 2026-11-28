event_inherited();
image_index = image_number - 1;
scr_animation_blocker_delete();

switch (animation_state)
{
    case "jump_start":
        scr_enemy_poly_cell_posgrid_clear(grid_x, grid_y);
        var _x = jumpCoordsArray[0];
        var _y = jumpCoordsArray[1];
        scr_change_coordinat(_x, _y, id, false, !scr_isInFog(_x, _y, false, true));
        scr_enemy_poly_cell_posgrid_fill(grid_x, grid_y);
        scr_skill_set_animation(16059, "jump");
        scr_audio_play_at(1932);
        break;
    
    case "jump":
        event_user(5);
        scr_skill_set_animation(13660, "jump_end", 0);
        scr_collision_add_enemy(o_controller.newgrid, xx div 26, yy div 26);
        ds_grid_set(o_controller.posgrid, xx div 26, yy div 26, id);
        break;
    
    case "jump_end":
        scr_skill_set_animation(8944, "aIdle", 0);
        scr_collision_add_enemy(o_controller.newgrid, xx div 26, yy div 26);
        ds_grid_set(o_controller.posgrid, xx div 26, yy div 26, id);
        break;
    
    case "dash_attack":
        scr_skill_set_animation(7697, "aIdle", 0);
        scr_disable_lt();
        break;
    
    case "eatcorpce":
        scr_skill_set_animation(7697, "aIdle", 0);
        break;
    
    case "dashmiss":
        scr_skill_set_animation(7697, "aIdle", 0);
        break;
    
    case "dashfail":
        scr_skill_set_animation(7697, "aIdle", 0);
        break;
    
    case "slash":
        scr_skill_set_animation(7697, "aIdle", 0);
        break;
    
    case "aether_start":
        scr_skill_set_animation(6539, "aether_loop", 0);
        scr_set_lt();
        
        if (!audio_is_playing(snd_manticore_primalaether_warning_loop))
            scr_audio_play_at_loop(234);
        
        break;
    
    case "aether_loop":
        scr_skill_set_animation(6539, "aether_loop", 0);
        scr_set_lt();
        break;
    
    case "servantSpawn":
        scr_skill_set_animation(8944, "aIdle", 0);
        scr_disable_lt();
        break;
    
    case "aether_end":
        scr_skill_set_animation(8944, "aIdle", 0);
        audio_stop_sound(snd_manticore_primalaether_warning_loop);
        scr_disable_lt();
        break;
    
    case "Clout":
        scr_skill_set_animation(8944, "aIdle", 0, 0);
        image_speed = 1;
        break;
    
    case "vengenceStart":
        scr_skill_set_animation(14573, "vengenceLoop", 0);
        scr_audio_play_at_loop(590);
        scr_set_lt();
        break;
    
    case "vengenceLoop":
        scr_skill_set_animation(14573, "vengenceLoop", 0);
        scr_set_lt();
        break;
    
    case "vengenceEnd":
        scr_skill_set_animation(8944, "aIdle", 0);
        scr_disable_lt();
        break;
    
    case "bonefires":
        scr_skill_set_animation(8944, "aIdle", 0);
        scr_disable_lt();
        break;
    
    case "aIdle":
        spr = 8944;
        sprite_index = spr;
        is_life = false;
        image_speed = 1;
        image_index = 0;
        scr_disable_lt();
        var _snd = scr_random_snd_list(sound_animation_list);
        scr_audio_play_at(_snd);
        break;
}
