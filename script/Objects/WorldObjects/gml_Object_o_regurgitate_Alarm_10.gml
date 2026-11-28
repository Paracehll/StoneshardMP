with (owner)
{
    var _spr = __asset_get_index(sprite_get_name(default_sprite) + "_regurgitate");
    
    if (_spr == -1)
        _spr = 16164;
    
    scr_skill_set_animation(_spr, "regurgitate", 1, 0);
    
    if (_spr == 10022)
    {
        with (scr_guiAnimation(13478, 1, 1, 0))
        {
            scr_set_lt();
            scr_audio_play_at(624);
        }
    }
    else
    {
        scr_audio_play_at(2396);
    }
}

event_inherited();
