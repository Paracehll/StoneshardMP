switch (guiInteractiveState)
{
    case 0:
        simpleHoverText = ds_map_find_value_ext(global.tier_description, text, "N/A");
        hoverID = scr_hoverCreate(id, id, 9537, [0, 1, -2, 0]);
        break;
    
    case 1:
        hoverID = scr_hoverDestroy(hoverID);
        break;
    
    case 4:
        if (!active)
        {
            audio_play_sound(snd_ui_window_subbutton_st_1, 3, 0);
            event_user(15);
        }
        
        break;
}
