switch (guiInteractiveState)
{
    case 0:
        enter = true;
        break;
    
    case 1:
        enter = false;
        break;
    
    case 4:
        audio_play_sound(snd_ui_window_subbutton_st_1, 3, 0);
        event_user(0);
}
