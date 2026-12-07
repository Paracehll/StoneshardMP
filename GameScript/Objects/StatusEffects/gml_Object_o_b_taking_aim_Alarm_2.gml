event_inherited();

with (owner)
{
    if (!is_player())
        reload = true;
    
    if (!other.is_load)
    {
        var _sprite = 735;
        
        if (!is_player())
        {
            if (isCrossbowmanEnemy)
                _sprite = 13867;
            else if (isSlingman)
                _sprite = 16591;
        }
        else if (isCrossbowman)
        {
            _sprite = 13867;
        }
        else if (isSlingman)
        {
            _sprite = 16591;
        }
        
        if (_sprite == 16591)
        {
            audio_stop_sound(snd_skill_ranged_sling_aim);
            scr_audio_play_at(2500);
        }
        else
        {
            audio_stop_sound(snd_skill_ranged_bow_aim);
            scr_audio_play_at(1216);
        }
        
        scr_guiAnimation_ext(x, y, _sprite, 1, 1);
    }
}

event_user(5);
