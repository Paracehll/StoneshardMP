switch (guiInteractiveState)
{
    case 0:
        if (alarm[1] == -1 && is_activate)
        {
            image_index = 2;
            scr_audio_play_hover_pitch(enter_snd);
            enter = true;
        }
        
        break;
    
    case 1:
        if (alarm[1] == -1 && is_activate)
        {
            image_index = 0;
            enter = false;
            pressed = false;
        }
        
        break;
    
    case 2:
        if (alarm[1] == -1 && is_activate)
        {
            image_index = 1;
            
            if (pre_click_snd != -4)
                audio_play_sound(pre_click_snd, 3, false);
            
            pressed = true;
        }
        
        break;
    
    case 4:
        if (alarm[1] == -1 && is_activate && pressed)
        {
            image_index = 2;
            
            if (click_snd != -4)
            {
                if (audio_is_playing(click_snd))
                    audio_stop_sound(click_snd);
                
                audio_play_sound(click_snd, 2, false);
            }
            
            if (event != -4)
                event_user(event);
            
            pressed = false;
        }
        
        break;
}
