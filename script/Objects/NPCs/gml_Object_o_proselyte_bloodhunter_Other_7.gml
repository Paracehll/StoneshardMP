is_life = true;
image_index = image_number - 1;
image_speed = 0;
scr_animation_blocker_delete();

switch (animation_state)
{
    case "dash_start":
        with (o_wicked_hunt)
            alarm[1] = max(1, scr_tile_distance_native(id, owner) * 3);
        
        animation_state = "aIdle";
        scr_animation_blocker_create();
        break;
    
    case "dash_charge":
        animation_state = "aIdle";
        break;
    
    case "jump_start":
        scr_change_coordinat(jumpCoordsArray[0], jumpCoordsArray[1]);
        scr_skill_set_animation(10330, "jump");
        scr_audio_play_at(1932);
        break;
    
    case "jump":
        scr_skill_set_animation(default_sprite, "aIdle", 0);
        scr_collision_add_enemy(o_controller.newgrid, xx / 26, yy / 26);
        ds_grid_set(o_controller.posgrid, xx / 26, yy / 26, id);
        break;
    
    case "aIdle":
        spr = default_sprite;
        sprite_index = spr;
        is_life = true;
        image_speed = 1;
        image_index = 0;
        scr_disable_lt();
        break;
    
    case "dash_attack":
        scr_skill_set_animation(default_sprite, "aIdle", 0);
        scr_disable_lt();
        break;
    
    case "dashmiss":
        scr_skill_set_animation(default_sprite, "aIdle", 0);
        break;
    
    case "dashfail":
        scr_skill_set_animation(default_sprite, "aIdle", 0);
        break;
    
    case "slash":
        scr_skill_set_animation(default_sprite, "aIdle", 0);
        break;
}
