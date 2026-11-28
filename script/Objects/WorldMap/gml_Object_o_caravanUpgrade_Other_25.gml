switch (guiInteractiveState)
{
    case 0:
        enter = true;
        hoverID = scr_hoverCreate(id, id, 4557, [2, 1, 8, 0, 0, 1, -8, 0, 1, 0, 0, -8, 1, 2, 0, 8]);
        break;
    
    case 1:
        enter = false;
        pressed = false;
        hoverID = scr_hoverDestroy(hoverID);
        break;
    
    case 2:
        pressed = true;
        break;
    
    case 4:
        if (pressed)
        {
            if (!is_open && can_learn && itemsExist)
            {
                with (scr_guiCreateContainer(global.guiBaseContainerVisible, 5792))
                {
                    owner = other.id;
                    text = ds_list_find_value(global.caravan_other_text, 1) + scr_actionsLogGetSpace() + scr_actionsLogGetSymbol("openQuote") + other.title + scr_actionsLogGetSymbol("closeQuote") + scr_actionsLogGetSymbol("dot");
                }
                
                hoverID = scr_hoverDestroy(hoverID, false);
            }
        }
        
        break;
}
