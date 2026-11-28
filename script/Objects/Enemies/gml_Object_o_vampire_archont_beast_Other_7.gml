image_index = image_number - 1;
image_speed = 0;
is_life = true;
scr_animation_blocker_delete();

switch (animation_state)
{
    case "dash_start":
        with (o_bestial_charge)
            alarm[1] = max(1, scr_tile_distance_native(id, owner) * 3);
        
        animation_state = "aIdle";
        scr_animation_blocker_create();
        break;
    
    case "dash_charge":
        animation_state = "aIdle";
        break;
    
    case "aIdle":
        spr = 702;
        sprite_index = spr;
        is_life = false;
        image_speed = 1;
        image_index = 0;
        scr_disable_lt();
        break;
    
    case "jump_start":
        scr_change_coordinat(jumpCoordsArray[0], jumpCoordsArray[1]);
        scr_skill_set_animation(7702, "jump");
        scr_audio_play_at(1932);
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
    
    case "jump":
        scr_skill_set_animation(7697, "aIdle", 0);
        scr_collision_add_enemy(o_controller.newgrid, xx / 26, yy / 26);
        ds_grid_set(o_controller.posgrid, xx / 26, yy / 26, id);
        break;
    
    case "slash":
        scr_skill_set_animation(7697, "aIdle", 0);
        break;
    
    case "batscast_start":
        scr_skill_set_animation(7704, "batscast_loop", 0);
        
        if (!audio_is_playing(snd_prologue_boss_phantom_bats_2))
            scr_audio_play_at_loop(1928, 390);
        
        break;
    
    case "batscast_loop":
        image_index = 0;
        image_speed = 1;
        is_life = false;
        break;
    
    case "batscast":
        scr_skill_set_animation(7697, "aIdle", 0);
        scr_disable_lt();
        break;
}
