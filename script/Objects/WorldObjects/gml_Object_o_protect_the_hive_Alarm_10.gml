with (owner)
{
    var _spr = __asset_get_index(sprite_get_name(default_sprite) + "_protectthehive");
    
    if (_spr == -1)
        _spr = 10725;
    
    scr_skill_set_animation(_spr, "protectthehive", 1, 0);
    var _snd = (object_index == o_rockeater_worker) ? 392 : 615;
    scr_audio_play_at(_snd);
}

event_inherited();
