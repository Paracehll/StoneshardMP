with (owner)
{
    var _spr = 16950;
    scr_skill_set_animation(_spr, "egglay", 1, 0);
    scr_audio_play_at(2454);
    
    with (scr_guiAnimation_ext(x, y, 12534))
        depth_offset = 1;
}

event_inherited();
