switch (guiInteractiveState)
{
    case 0:
        enter = true;
        
        if (hoverHas)
            hoverID = scr_hoverCreate(id, id, 2714, [0, 1, -5, nameMaxHeight / 2, 2, 1, 5, nameMaxHeight / 2, 1, 0, 0, -5, 1, 2, 0, 5]);
        
        break;
    
    case 1:
        enter = false;
        pressed = false;
        
        if (hoverHas)
            hoverID = scr_hoverDestroy(hoverID);
        
        break;
    
    case 2:
        pressed = true;
        break;
    
    case 4:
        if (pressed)
            event_user(0);
        
        break;
}
