if (!is_neutral)
{
    if (state == "threat")
    {
        if (spr == threat_sprite_start)
        {
            spr = threat_sprite_loop;
            sprite_index = threat_sprite_loop;
        }
        
        if (is_array(threat_sound_array))
        {
            if (object_index != o_harpy)
                audio_stop_sound(threat_sound);
            
            if (!audio_is_playing(threat_sound))
            {
                var _can_play = true;
                
                with (object_index)
                {
                    if (id != other.id && visible)
                    {
                        if (audio_is_playing(threat_sound))
                            _can_play = false;
                    }
                }
                
                if (_can_play)
                    threat_sound = scr_audio_play_at(threat_sound_array[1]);
            }
        }
    }
    else
    {
        if (spr == flying_sprite_start)
        {
            spr = flying_sprite;
            sprite_index = spr;
            image_index = 0;
        }
        else if (spr == flying_sprite_end)
        {
            spr = default_sprite;
            sprite_index = spr;
            image_index = 0;
        }
        else if (spr == threat_sprite_cancel)
        {
            spr = default_sprite;
            sprite_index = spr;
            image_index = 0;
        }
        
        scr_enemy_stop_animation();
        
        if (audio_is_playing(threat_sound))
            audio_stop_sound(threat_sound);
    }
}
