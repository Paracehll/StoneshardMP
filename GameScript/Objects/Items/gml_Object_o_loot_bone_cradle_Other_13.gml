event_inherited();

if (!instance_exists(o_cutscene_start_trigger) && instance_exists(o_manticore_intro) && scr_quest_get_started("questManticore") && scr_quest_get_progress("questManticore", "questManticore_KillManticore") < 0)
{
    with (o_manticore_intro)
    {
        with (o_player)
            scr_change_coordinat(530, 479);
        
        scr_animation_blocker_create();
        alarm[0] = 2;
        image_speed = 1;
        scr_camera_set_target(id);
        audio_play_sound(snd_manticore_intro, 1, 0);
    }
}
