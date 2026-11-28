function scr_threat_end()
{
    var _threat_sound = false;
    
    if (sprite_exists(threat_sprite_end))
    {
        spr = threat_sprite_end;
        sprite_index = spr;
        image_index = 0;
        _threat_sound = true;
    }
    else
    {
        var _is_can_fly_after_threat = is_can_fly_after_threat;
        var _threat_sprite_cancel = sprite_exists(threat_sprite_cancel);
        var _is_idle = state == "idle";
        
        if (_is_idle && _threat_sprite_cancel)
        {
            var _sprite = default_sprite;
            
            if (sprite_exists(threat_sprite_cancel))
            {
                _sprite = threat_sprite_cancel;
                
                if (array_length(threat_sound_array) > 3)
                    scr_audio_play_at(threat_sound_array[3]);
            }
            
            spr = _sprite;
            sprite_index = spr;
            image_index = 0;
            _threat_sound = true;
        }
        
        if (!_is_idle && _is_can_fly_after_threat)
        {
            scr_enemy_toggle_flight(true);
            image_index = 0;
            _threat_sound = true;
        }
    }
    
    if (_threat_sound)
    {
        if (is_array(threat_sound_array))
        {
            if (audio_is_playing(threat_sound))
                audio_stop_sound(threat_sound);
            
            scr_audio_play_at(threat_sound_array[2]);
        }
    }
}
