script = function()
{
    with (o_manticore_intro)
    {
        alarm[0] = 2;
        image_speed = 1;
        scr_camera_set_target(id);
        audio_play_sound(snd_manticore_intro, 1, 0);
    }
    
    scr_skills_tiles_region_clear(bbox_left, bbox_top, bbox_right, bbox_bottom);
    
    with (o_manticorecavedoor)
        event_user(6);
};

on_cutscene_start = function()
{
    with (o_hornets)
        HP = 0;
};

script_time_delay = room_speed;
needStartPosition = false;
