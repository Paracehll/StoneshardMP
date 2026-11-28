with (owner)
{
    var _spr = __asset_get_index(sprite_get_name(default_sprite) + "_tunneltrough_in");
    
    if (_spr == -1)
        _spr = 12401;
    
    var _snd = (object_index == o_rockeater_hunter) ? 174 : 652;
    scr_audio_play_at(_snd);
    scr_skill_set_animation(_spr, "tunneltrough_in", 0, 0);
}

event_inherited();
