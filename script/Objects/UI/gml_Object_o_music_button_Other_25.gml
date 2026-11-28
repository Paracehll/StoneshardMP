switch (guiInteractiveState)
{
    case 0:
        if (!action_key_pressed)
        {
            image_index = 2;
            enter = true;
        }
        
        break;
    
    case 1:
        if (!action_key_pressed)
        {
            if (pressed)
                scr_guiInteractiveEventPerform(id, 4);
            
            enter = false;
            pressed = false;
            image_index = 0;
        }
        
        break;
    
    case 2:
        if (!pressed)
        {
            snd = audio_play_sound(click_snd, 2, 0);
            
            with (o_player)
                instance_create_depth(x + irandom_range(-15, 15), y - irandom_range(15, 20), depth - 1, o_musicicon);
            
            pressed = true;
            image_index = 1;
        }
        
        break;
    
    case 4:
        if (pressed && !action_key_pressed)
        {
            audio_sound_gain(snd, 0, 500);
            pressed = false;
            image_index = 2;
        }
        
        break;
}
