if (instance_exists(o_BrynnBoarHunt_ghoul_spawn_point))
{
    with (o_BrynnBoarHunt_ghoul_spawn_point)
    {
        with (scr_enemy_create(x, y, 2126, false, false))
        {
            scr_camera_set_target(id);
            scr_enemy_start_animation(4500);
            audio_stop_sound(snd_amb_ghoulquest_cellar_inside);
            scr_audio_play_at(142);
            scr_effect_create(2882, 100, id, id);
            ai_is_on = false;
        }
        
        instance_destroy();
    }
    
    instance_destroy(o_Toolshop_body);
    
    with (o_fogrender)
        event_user(2);
    
    scr_cutscene_start();
}

event_inherited();
