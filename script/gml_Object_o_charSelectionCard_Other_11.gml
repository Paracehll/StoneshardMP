switch (guiInteractiveState)
{
    case 0:
        enter = true;
        break;
    
    case 1:
        enter = false;
        break;
    
    case 4:
        if (enter && !selected)
        {
            with (o_charSelectionCard)
                selected = false;
            
            selected = true;
            audio_play_sound(snd_dialog_window_text_click_next_1_st, 1, 0);
            event_user(0);
        }
        
        break;
}
