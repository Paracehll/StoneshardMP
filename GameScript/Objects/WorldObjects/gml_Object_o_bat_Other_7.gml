if (animation_state == "aIdle")
{
    if (!audio_is_playing(idle_sound) && audio_emitter_exists(sound_emitter))
    {
        var _snd = scr_random_snd_list(sound_animation_list);
        idle_sound = audio_play_sound_on(sound_emitter, _snd, 1, 4);
    }
    
    event_inherited();
}
else
{
    switch (animation_state)
    {
        case "fly_away":
            scr_animation_blocker_delete();
            instance_destroy_enemy_not_execute();
            scr_collision_add_enemy(o_controller.newgrid, x div 26, y div 26);
            break;
        
        case "fly_return":
            scr_animation_blocker_delete();
            scr_stateIndicatorDestroy(id);
            scr_unitRenderHiddenUpdate(id, true);
            var _x = x;
            scr_change_coordinat(-1000, y, id, true);
            scr_collision_add_enemy(o_controller.newgrid, _x div 26, y div 26);
            break;
        
        case "fly_to_tile":
            ai_is_on = true;
            default_sprite = 9821;
            scr_enemy_stop_animation();
            animation_state = "aIdle";
            depth_add = 18;
            
            if (instance_exists(target))
                scr_setside(target);
            
            break;
    }
}
