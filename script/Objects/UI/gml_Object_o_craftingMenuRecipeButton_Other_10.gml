switch (guiInteractiveState)
{
    case 0:
        enter = true;
        scr_crafting_recipe_components_check(id);
        
        if (!attributes_data_updated)
        {
            scr_consum_get_value_for_hover(idName);
            attributes_data_updated = true;
        }
        
        hoverID = scr_hoverCreate(id, id, 198, [2, 1, 16, 0]);
        break;
    
    case 1:
        enter = false;
        hoverID = scr_hoverDestroy(hoverID);
        break;
    
    case 4:
        if (!active)
        {
            audio_play_sound(snd_ui_window_subbutton_st_1, 3, 0);
            event_user(1);
        }
        
        break;
}
