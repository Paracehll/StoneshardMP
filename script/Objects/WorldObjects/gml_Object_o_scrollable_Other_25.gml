switch (guiInteractiveState)
{
    case 0:
        image_index = 1;
        
        if (!select)
            scr_audio_play_hover_pitch(enter_snd);
        
        break;
    
    case 1:
        if (!select)
            image_index = 0;
        
        break;
    
    case 2:
        select = true;
        selectOffsetX = global.guiMouseX - x;
        selectOffsetY = global.guiMouseY - y;
        global.scrollbar_drag = true;
        
        if (pre_click_snd != -4)
            audio_play_sound(pre_click_snd, 3, 0);
        
        break;
    
    case 22:
        if (select)
        {
            select = false;
            selectOffsetX = 0;
            selectOffsetY = 0;
            global.scrollbar_drag = false;
            
            if (!position_meeting(global.guiMouseX, global.guiMouseY, id))
                image_index = 0;
        }
        
        break;
}
