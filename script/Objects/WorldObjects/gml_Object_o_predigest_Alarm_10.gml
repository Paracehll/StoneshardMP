with (owner)
{
    var _spr = __asset_get_index(sprite_get_name(default_sprite) + "_salvo_cast");
    
    if (_spr == -1)
        _spr = 12857;
    
    var _snd = 490;
    
    if (object_index == o_rockeater_worker)
        _snd = 528;
    else if (object_index == o_rockeater_soldier)
        _snd = 2162;
    
    scr_audio_play_at(_snd);
    scr_skill_set_animation(_spr, "_salvo_cast", 1, 0);
}

event_inherited();
